From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-kernels: 5.19.1 -> 5.19.2
Date: Wed, 17 Aug 2022 15:26:57 +0000
Message-ID: <187126.c1218163568@nixpkgs.nixlore.dev>
In-Reply-To: <187126@nixpkgs.nixlore.dev>
References: <187126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187126#issuecomment-1218163568
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 187126` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  34 packages marked as broken and skipped:

- linuxKernel.packages.linux_zen.akvcam
- linuxKernel.packages.linux_zen.apfs
- linuxKernel.packages.linux_zen.ax99100
- linuxKernel.packages.linux_zen.can-isotp
- linuxKernel.packages.linux_zen.dpdk
- linuxKernel.packages.linux_zen.dpdk-kmods
- linuxKernel.packages.linux_zen.ena
- linuxKernel.packages.linux_zen.intel-speed-select
- linuxKernel.packages.linux_zen.ixgbevf
- linuxKernel.packages.linux_zen.kvdo
- linuxKernel.packages.linux_zen.mwprocapture
- linuxKernel.packages.linux_zen.mxu11x0
- linuxKernel.packages.linux_zen.ndiswrapper
- linuxKernel.packages.linux_zen.nvidia_x11_beta
- linuxKernel.packages.linux_zen.nvidia_x11_beta_open
- linuxKernel.packages.linux_zen.nvidia_x11_legacy340
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_zen.nvidiabl
- linuxKernel.packages.linux_zen.openafs
- linuxKernel.packages.linux_zen.phc-intel
- linuxKernel.packages.linux_zen.r8125
- linuxKernel.packages.linux_zen.r8168
- linuxKernel.packages.linux_zen.rtl8188eus-aircrack
- linuxKernel.packages.linux_zen.rtl8189es
- linuxKernel.packages.linux_zen.rtl8192eu
- linuxKernel.packages.linux_zen.rtl8723bs
- linuxKernel.packages.linux_zen.rtl8812au
- linuxKernel.packages.linux_zen.rtl88xxau-aircrack
- linuxKernel.packages.linux_zen.sch_cake
- linuxKernel.packages.linux_zen.tbs
- linuxKernel.packages.linux_zen.vmware
- linuxKernel.packages.linux_zen.zfs
- linuxKernel.packages.linux_zen.zfsUnstable

  6 packages failed to build:

- linuxKernel.packages.linux_zen.rtl8189fs
- linuxKernel.packages.linux_zen.rtl8814au
- linuxKernel.packages.linux_zen.rtl8821au
- linuxKernel.packages.linux_zen.rtl8821ce
- linuxKernel.packages.linux_zen.rtl8821cu
- linuxKernel.packages.linux_zen.rtl88x2bu

  63 packages built:

- linuxKernel.kernels.linux_zen
- linuxKernel.packages.linux_zen.acpi_call
- linuxKernel.packages.linux_zen.asus-ec-sensors
- linuxKernel.packages.linux_zen.asus-wmi-sensors
- linuxKernel.packages.linux_zen.batman_adv
- linuxKernel.packages.linux_zen.bbswitch
- linuxKernel.packages.linux_zen.broadcom_sta
- linuxKernel.packages.linux_zen.chipsec
- linuxKernel.packages.linux_zen.cpupower
- linuxKernel.packages.linux_zen.cryptodev
- linuxKernel.packages.linux_zen.ddcci-driver
- linuxKernel.packages.linux_zen.dddvb
- linuxKernel.packages.linux_zen.digimend
- linuxKernel.packages.linux_zen.evdi
- linuxKernel.packages.linux_zen.facetimehd
- linuxKernel.packages.linux_zen.fwts-efi-runtime
- linuxKernel.packages.linux_zen.gcadapter-oc-kmod
- linuxKernel.packages.linux_zen.hid-ite8291r3
- linuxKernel.packages.linux_zen.hid-nintendo
- linuxKernel.packages.linux_zen.hyperv-daemons
- linuxKernel.packages.linux_zen.isgx
- linuxKernel.packages.linux_zen.it87
- linuxKernel.packages.linux_zen.ithc
- linuxKernel.packages.linux_zen.jool
- linuxKernel.packages.linux_zen.kvmfr
- linuxKernel.packages.linux_zen.liquidtux
- linuxKernel.packages.linux_zen.lttng-modules
- linuxKernel.packages.linux_zen.mba6x_bl
- linuxKernel.packages.linux_zen.mbp2018-bridge-drv
- linuxKernel.packages.linux_zen.netatop
- linuxKernel.packages.linux_zen.new-lg4ff
- linuxKernel.packages.linux_zen.nvidia_x11
- linuxKernel.packages.linux_zen.nvidia_x11_legacy470
- linuxKernel.packages.linux_zen.openrazer
- linuxKernel.packages.linux_zen.perf
- linuxKernel.packages.linux_zen.ply
- linuxKernel.packages.linux_zen.prl-tools
- linuxKernel.packages.linux_zen.qc71_laptop
- linuxKernel.packages.linux_zen.rr-zen_workaround
- linuxKernel.packages.linux_zen.rtlwifi_new
- linuxKernel.packages.linux_zen.sysdig
- linuxKernel.packages.linux_zen.system76
- linuxKernel.packages.linux_zen.system76-acpi
- linuxKernel.packages.linux_zen.system76-io
- linuxKernel.packages.linux_zen.systemtap
- linuxKernel.packages.linux_zen.tmon
- linuxKernel.packages.linux_zen.tp_smapi
- linuxKernel.packages.linux_zen.turbostat
- linuxKernel.packages.linux_zen.tuxedo-keyboard
- linuxKernel.packages.linux_zen.usbip
- linuxKernel.packages.linux_zen.v4l2loopback
- linuxKernel.packages.linux_zen.v86d
- linuxKernel.packages.linux_zen.veikk-linux-driver
- linuxKernel.packages.linux_zen.vendor-reset
- linuxKernel.packages.linux_zen.vhba
- linuxKernel.packages.linux_zen.virtio_vmmci
- linuxKernel.packages.linux_zen.virtualbox
- linuxKernel.packages.linux_zen.virtualboxGuestAdditions
- linuxKernel.packages.linux_zen.vmm_clock
- linuxKernel.packages.linux_zen.x86_energy_perf_policy
- linuxKernel.packages.linux_zen.xone
- linuxKernel.packages.linux_zen.xpadneo
- linuxKernel.packages.linux_zen.zenpower
