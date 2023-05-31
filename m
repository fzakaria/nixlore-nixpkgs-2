From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages_5_4_hardened.kernel: fix broken KConfig
Date: Wed, 31 May 2023 11:23:50 +0000
Message-ID: <235027.c1570008013@nixpkgs.nixlore.dev>
In-Reply-To: <235027@nixpkgs.nixlore.dev>
References: <235027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235027#issuecomment-1570008013
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 235027` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.asus-ec-sensors
- linuxKernel.packages.linux_5_4_hardened.dpdk
- linuxKernel.packages.linux_5_4_hardened.dpdk.doc
- linuxKernel.packages.linux_5_4_hardened.dpdk.kmod
- linuxKernel.packages.linux_5_4_hardened.exfat-nofuse
- linuxKernel.packages.linux_5_4_hardened.hid-ite8291r3
- linuxKernel.packages.linux_5_4_hardened.ipu6-drivers
- linuxKernel.packages.linux_5_4_hardened.ithc
- linuxKernel.packages.linux_5_4_hardened.ivsc-driver
- linuxKernel.packages.linux_5_4_hardened.ixgbevf
- linuxKernel.packages.linux_5_4_hardened.kvdo
- linuxKernel.packages.linux_5_4_hardened.lenovo-legion-module
- linuxKernel.packages.linux_5_4_hardened.liquidtux
- linuxKernel.packages.linux_5_4_hardened.lkrg
- linuxKernel.packages.linux_5_4_hardened.lttng-modules
- linuxKernel.packages.linux_5_4_hardened.openafs
- linuxKernel.packages.linux_5_4_hardened.phc-intel
- linuxKernel.packages.linux_5_4_hardened.r8168
- linuxKernel.packages.linux_5_4_hardened.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_4_hardened.rtl8723bs
- linuxKernel.packages.linux_5_4_hardened.rtl8821ce
- linuxKernel.packages.linux_5_4_hardened.rtw89
- linuxKernel.packages.linux_5_4_hardened.sch_cake
- linuxKernel.packages.linux_5_4_hardened.tbs
- linuxKernel.packages.linux_5_4_hardened.vmware

  5 packages failed to build:

- linuxKernel.packages.linux_5_4_hardened.chipsec
- linuxKernel.packages.linux_5_4_hardened.chipsec.dist
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_5_4_hardened.sysdig

  97 packages built:

- linuxKernel.kernels.linux_4_14_hardened
- linuxKernel.kernels.linux_4_14_hardened.dev
- linuxKernel.kernels.linux_4_19_hardened
- linuxKernel.kernels.linux_4_19_hardened.dev
- linuxKernel.kernels.linux_5_4_hardened (linuxKernel.packages.linux_5_4_hardened.kernel)
- linuxKernel.kernels.linux_5_4_hardened.dev (linuxKernel.packages.linux_5_4_hardened.kernel.dev)
- linuxKernel.packages.linux_5_4_hardened.acpi_call
- linuxKernel.packages.linux_5_4_hardened.akvcam
- linuxKernel.packages.linux_5_4_hardened.apfs
- linuxKernel.packages.linux_5_4_hardened.asus-wmi-sensors
- linuxKernel.packages.linux_5_4_hardened.ax99100
- linuxKernel.packages.linux_5_4_hardened.batman_adv
- linuxKernel.packages.linux_5_4_hardened.bbswitch
- linuxKernel.packages.linux_5_4_hardened.broadcom_sta
- linuxKernel.packages.linux_5_4_hardened.can-isotp
- linuxKernel.packages.linux_5_4_hardened.ch9344
- linuxKernel.packages.linux_5_4_hardened.cryptodev
- linuxKernel.packages.linux_5_4_hardened.ddcci-driver
- linuxKernel.packages.linux_5_4_hardened.dddvb
- linuxKernel.packages.linux_5_4_hardened.digimend
- linuxKernel.packages.linux_5_4_hardened.dpdk-kmods
- linuxKernel.packages.linux_5_4_hardened.ena
- linuxKernel.packages.linux_5_4_hardened.evdi
- linuxKernel.packages.linux_5_4_hardened.facetimehd
- linuxKernel.packages.linux_5_4_hardened.fwts-efi-runtime
- linuxKernel.packages.linux_5_4_hardened.gcadapter-oc-kmod
- linuxKernel.packages.linux_5_4_hardened.hid-nintendo
- linuxKernel.packages.linux_5_4_hardened.isgx
- linuxKernel.packages.linux_5_4_hardened.it87
- linuxKernel.packages.linux_5_4_hardened.jool
- linuxKernel.packages.linux_5_4_hardened.kvmfr
- linuxKernel.packages.linux_5_4_hardened.mba6x_bl
- linuxKernel.packages.linux_5_4_hardened.mbp2018-bridge-drv
- linuxKernel.packages.linux_5_4_hardened.mwprocapture
- linuxKernel.packages.linux_5_4_hardened.mxu11x0
- linuxKernel.packages.linux_5_4_hardened.ndiswrapper
- linuxKernel.packages.linux_5_4_hardened.netatop
- linuxKernel.packages.linux_5_4_hardened.new-lg4ff
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_4_hardened.nvidiabl
- linuxKernel.packages.linux_5_4_hardened.openrazer
- linuxKernel.packages.linux_5_4_hardened.prl-tools
- linuxKernel.packages.linux_5_4_hardened.qc71_laptop
- linuxKernel.packages.linux_5_4_hardened.r8125
- linuxKernel.packages.linux_5_4_hardened.rr-zen_workaround
- linuxKernel.packages.linux_5_4_hardened.rtl8189es
- linuxKernel.packages.linux_5_4_hardened.rtl8189fs
- linuxKernel.packages.linux_5_4_hardened.rtl8192eu
- linuxKernel.packages.linux_5_4_hardened.rtl8723ds
- linuxKernel.packages.linux_5_4_hardened.rtl8812au
- linuxKernel.packages.linux_5_4_hardened.rtl8814au
- linuxKernel.packages.linux_5_4_hardened.rtl8821au
- linuxKernel.packages.linux_5_4_hardened.rtl8821cu
- linuxKernel.packages.linux_5_4_hardened.rtl88x2bu
- linuxKernel.packages.linux_5_4_hardened.rtl88xxau-aircrack
- linuxKernel.packages.linux_5_4_hardened.rtlwifi_new
- linuxKernel.packages.linux_5_4_hardened.system76
- linuxKernel.packages.linux_5_4_hardened.system76-acpi
- linuxKernel.packages.linux_5_4_hardened.system76-io
- linuxKernel.packages.linux_5_4_hardened.systemtap
- linuxKernel.packages.linux_5_4_hardened.tp_smapi
- linuxKernel.packages.linux_5_4_hardened.tuxedo-keyboard
- linuxKernel.packages.linux_5_4_hardened.v4l2loopback
- linuxKernel.packages.linux_5_4_hardened.v4l2loopback.bin
- linuxKernel.packages.linux_5_4_hardened.v86d
- linuxKernel.packages.linux_5_4_hardened.veikk-linux-driver
- linuxKernel.packages.linux_5_4_hardened.vendor-reset
- linuxKernel.packages.linux_5_4_hardened.vhba
- linuxKernel.packages.linux_5_4_hardened.virtio_vmmci
- linuxKernel.packages.linux_5_4_hardened.virtualbox
- linuxKernel.packages.linux_5_4_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_4_hardened.vmm_clock
- linuxKernel.packages.linux_5_4_hardened.wireguard
- linuxKernel.packages.linux_5_4_hardened.xone
- linuxKernel.packages.linux_5_4_hardened.xpadneo
- linuxKernel.packages.linux_5_4_hardened.zenpower
- linuxKernel.packages.linux_5_4_hardened.zfs
- linuxKernel.packages.linux_5_4_hardened.zfsUnstable
