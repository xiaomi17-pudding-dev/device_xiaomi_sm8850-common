#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(KERNEL_PREBUILT_DIR),)
$(error KERNEL_PREBUILT_DIR must be set by the device BoardConfig.mk)
endif

# Kernel headers
TARGET_NO_KERNEL_OVERRIDE ?= true
TARGET_KERNEL_SOURCE ?= $(KERNEL_PREBUILT_DIR)/kernel-headers

ifneq ($(TARGET_KERNEL_PLATFORM_TARGET),)
# Kleaf builds the GKI kernel and system_dlkm modules from source; the
# vendor_dlkm modules remain the stock prebuilts.
TARGET_PREBUILT_KERNEL_HEADERS := $(KERNEL_PREBUILT_DIR)/kernel-headers.tar.gz
TARGET_KERNEL_PREBUILT_VENDOR_MODULES := $(wildcard $(KERNEL_PREBUILT_DIR)/vendor_dlkm/*.ko)
endif

# DTB and DTBO
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_PREBUILT_DTBIMAGE_DIR := $(KERNEL_PREBUILT_DIR)/dtb
BOARD_PREBUILT_DTBOIMAGE := $(KERNEL_PREBUILT_DIR)/dtbo.img

# Kernel modules
KERNEL_MODULES_LOAD = $(strip $(shell awk '!seen[$$0]++' $(1)))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES := $(wildcard $(KERNEL_PREBUILT_DIR)/vendor_ramdisk/*.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(call KERNEL_MODULES_LOAD,$(KERNEL_PREBUILT_DIR)/vendor_ramdisk/modules.load)
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(call KERNEL_MODULES_LOAD,$(KERNEL_PREBUILT_DIR)/vendor_ramdisk/modules.load.recovery)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_BLOCKLIST_FILE := $(KERNEL_PREBUILT_DIR)/vendor_ramdisk/modules.blocklist
ifneq ($(TARGET_KERNEL_PLATFORM_TARGET),)
BOARD_VENDOR_KERNEL_MODULES :=
BOARD_SYSTEM_KERNEL_MODULES :=
else
BOARD_VENDOR_KERNEL_MODULES := $(wildcard $(KERNEL_PREBUILT_DIR)/vendor_dlkm/*.ko)
BOARD_SYSTEM_KERNEL_MODULES := $(wildcard $(KERNEL_PREBUILT_DIR)/system_dlkm/*.ko)
endif
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(call KERNEL_MODULES_LOAD,$(KERNEL_PREBUILT_DIR)/vendor_dlkm/modules.load)
BOARD_VENDOR_KERNEL_MODULES_BLOCKLIST_FILE := $(KERNEL_PREBUILT_DIR)/vendor_dlkm/modules.blocklist
BOARD_SYSTEM_KERNEL_MODULES_LOAD := $(call KERNEL_MODULES_LOAD,$(KERNEL_PREBUILT_DIR)/system_dlkm/modules.load)
BOARD_SYSTEM_KERNEL_MODULES_BLOCKLIST_FILE := $(KERNEL_PREBUILT_DIR)/vendor_dlkm/system_dlkm.modules.blocklist
