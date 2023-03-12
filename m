From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: 5.15.100 -> 5.15.101
Date: Sun, 12 Mar 2023 14:12:26 +0000
Message-ID: <220831.c1465210467@nixpkgs.nixlore.dev>
In-Reply-To: <220831@nixpkgs.nixlore.dev>
References: <220831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220831#issuecomment-1465210467
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 220831` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_15.ixgbevf
- linuxKernel.packages.linux_5_15.mxu11x0
- linuxKernel.packages.linux_5_15.ndiswrapper
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_15.phc-intel
- linuxKernel.packages.linux_5_15.r8125
- linuxKernel.packages.linux_5_15.rtl8723bs
- linuxKernel.packages.linux_5_15.sch_cake
- linuxKernel.packages.linux_5_15.tbs

  1 package failed to build:

- linuxKernel.packages.linux_5_15.prl-tools

  96 packages built:

- linuxKernel.kernels.linux_5_15
- linuxKernel.packages.linux_5_15.acpi_call
- linuxKernel.packages.linux_5_15.akvcam
- linuxKernel.packages.linux_5_15.apfs
- linuxKernel.packages.linux_5_15.asus-ec-sensors
- linuxKernel.packages.linux_5_15.asus-wmi-sensors
- linuxKernel.packages.linux_5_15.ax99100
- linuxKernel.packages.linux_5_15.batman_adv
- linuxKernel.packages.linux_5_15.bbswitch
- linuxKernel.packages.linux_5_15.broadcom_sta
- linuxKernel.packages.linux_5_15.can-isotp
- linuxKernel.packages.linux_5_15.chipsec
- linuxKernel.packages.linux_5_15.cpupower
- linuxKernel.packages.linux_5_15.cryptodev
- linuxKernel.packages.linux_5_15.ddcci-driver
- linuxKernel.packages.linux_5_15.dddvb
- linuxKernel.packages.linux_5_15.digimend
- linuxKernel.packages.linux_5_15.dpdk
- linuxKernel.packages.linux_5_15.dpdk-kmods
- linuxKernel.packages.linux_5_15.ena
- linuxKernel.packages.linux_5_15.evdi
- linuxKernel.packages.linux_5_15.facetimehd
- linuxKernel.packages.linux_5_15.fwts-efi-runtime
- linuxKernel.packages.linux_5_15.gcadapter-oc-kmod
- linuxKernel.packages.linux_5_15.hid-ite8291r3
- linuxKernel.packages.linux_5_15.hid-nintendo
- linuxKernel.packages.linux_5_15.hyperv-daemons
- linuxKernel.packages.linux_5_15.intel-speed-select
- linuxKernel.packages.linux_5_15.isgx
- linuxKernel.packages.linux_5_15.it87
- linuxKernel.packages.linux_5_15.ithc
- linuxKernel.packages.linux_5_15.jool
- linuxKernel.packages.linux_5_15.kvdo
- linuxKernel.packages.linux_5_15.kvmfr
- linuxKernel.packages.linux_5_15.liquidtux
- linuxKernel.packages.linux_5_15.lkrg
- linuxKernel.packages.linux_5_15.lttng-modules
- linuxKernel.packages.linux_5_15.mba6x_bl
- linuxKernel.packages.linux_5_15.mbp2018-bridge-drv
- linuxKernel.packages.linux_5_15.mwprocapture
- linuxKernel.packages.linux_5_15.netatop
- linuxKernel.packages.linux_5_15.new-lg4ff
- linuxKernel.packages.linux_5_15.nvidia_x11
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidiabl
- linuxKernel.packages.linux_5_15.openafs
- linuxKernel.packages.linux_5_15.openrazer
- linuxKernel.packages.linux_5_15.perf
- linuxKernel.packages.linux_5_15.ply
- linuxKernel.packages.linux_5_15.qc71_laptop
- linuxKernel.packages.linux_5_15.r8168
- linuxKernel.packages.linux_5_15.rr-zen_workaround
- linuxKernel.packages.linux_5_15.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_15.rtl8189es
- linuxKernel.packages.linux_5_15.rtl8189fs
- linuxKernel.packages.linux_5_15.rtl8192eu
- linuxKernel.packages.linux_5_15.rtl8723ds
- linuxKernel.packages.linux_5_15.rtl8812au
- linuxKernel.packages.linux_5_15.rtl8814au
- linuxKernel.packages.linux_5_15.rtl8821au
- linuxKernel.packages.linux_5_15.rtl8821ce
- linuxKernel.packages.linux_5_15.rtl8821cu
- linuxKernel.packages.linux_5_15.rtl88x2bu
- linuxKernel.packages.linux_5_15.rtl88xxau-aircrack
- linuxKernel.packages.linux_5_15.rtlwifi_new
- linuxKernel.packages.linux_5_15.rtw89
- linuxKernel.packages.linux_5_15.sysdig
- linuxKernel.packages.linux_5_15.system76
- linuxKernel.packages.linux_5_15.system76-acpi
- linuxKernel.packages.linux_5_15.system76-io
- linuxKernel.packages.linux_5_15.systemtap
- linuxKernel.packages.linux_5_15.tmon
- linuxKernel.packages.linux_5_15.tp_smapi
- linuxKernel.packages.linux_5_15.turbostat
- linuxKernel.packages.linux_5_15.tuxedo-keyboard
- linuxKernel.packages.linux_5_15.usbip
- linuxKernel.packages.linux_5_15.v4l2loopback
- linuxKernel.packages.linux_5_15.v86d
- linuxKernel.packages.linux_5_15.veikk-linux-driver
- linuxKernel.packages.linux_5_15.vendor-reset
- linuxKernel.packages.linux_5_15.vhba
- linuxKernel.packages.linux_5_15.virtio_vmmci
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15.vmm_clock
- linuxKernel.packages.linux_5_15.vmware
- linuxKernel.packages.linux_5_15.x86_energy_perf_policy
- linuxKernel.packages.linux_5_15.xone
- linuxKernel.packages.linux_5_15.xpadneo
- linuxKernel.packages.linux_5_15.zenpower
- linuxKernel.packages.linux_5_15.zfs
- linuxKernel.packages.linux_5_15.zfsUnstable
