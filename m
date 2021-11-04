From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_xanmod: 5.14.15 -> 5.14.16
Date: Thu, 04 Nov 2021 23:05:54 +0000
Message-ID: <144632.c961498105@nixpkgs.nixlore.dev>
In-Reply-To: <144632@nixpkgs.nixlore.dev>
References: <144632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144632#issuecomment-961498105
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 144632` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- linuxKernel.packages.linux_xanmod.anbox
- linuxKernel.packages.linux_xanmod.ixgbevf
- linuxKernel.packages.linux_xanmod.mxu11x0
- linuxKernel.packages.linux_xanmod.ndiswrapper
- linuxKernel.packages.linux_xanmod.phc-intel
- linuxKernel.packages.linux_xanmod.r8125
- linuxKernel.packages.linux_xanmod.rtl8723bs
- linuxKernel.packages.linux_xanmod.rtlwifi_new
- linuxKernel.packages.linux_xanmod.sch_cake
- linuxKernel.packages.linux_xanmod.tbs
- linuxKernel.packages.linux_xanmod.xmm7360-pci

  4 packages failed to build:

- linuxKernel.packages.linux_xanmod.amdgpu-pro
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta

  77 packages built:

- linuxKernel.kernels.linux_xanmod
- linuxKernel.packages.linux_xanmod.acpi_call
- linuxKernel.packages.linux_xanmod.akvcam
- linuxKernel.packages.linux_xanmod.apfs
- linuxKernel.packages.linux_xanmod.asus-wmi-sensors
- linuxKernel.packages.linux_xanmod.batman_adv
- linuxKernel.packages.linux_xanmod.bbswitch
- linuxKernel.packages.linux_xanmod.bcc
- linuxKernel.packages.linux_xanmod.bpftrace
- linuxKernel.packages.linux_xanmod.broadcom_sta
- linuxKernel.packages.linux_xanmod.can-isotp
- linuxKernel.packages.linux_xanmod.chipsec
- linuxKernel.packages.linux_xanmod.cpupower
- linuxKernel.packages.linux_xanmod.cryptodev
- linuxKernel.packages.linux_xanmod.ddcci-driver
- linuxKernel.packages.linux_xanmod.digimend
- linuxKernel.packages.linux_xanmod.dpdk-kmods
- linuxKernel.packages.linux_xanmod.ena
- linuxKernel.packages.linux_xanmod.evdi
- linuxKernel.packages.linux_xanmod.facetimehd
- linuxKernel.packages.linux_xanmod.fwts-efi-runtime
- linuxKernel.packages.linux_xanmod.gcadapter-oc-kmod
- linuxKernel.packages.linux_xanmod.hid-nintendo
- linuxKernel.packages.linux_xanmod.hyperv-daemons
- linuxKernel.packages.linux_xanmod.intel-speed-select
- linuxKernel.packages.linux_xanmod.isgx
- linuxKernel.packages.linux_xanmod.it87
- linuxKernel.packages.linux_xanmod.jool
- linuxKernel.packages.linux_xanmod.kvmfr
- linuxKernel.packages.linux_xanmod.lttng-modules
- linuxKernel.packages.linux_xanmod.mba6x_bl
- linuxKernel.packages.linux_xanmod.mbp2018-bridge-drv
- linuxKernel.packages.linux_xanmod.mwprocapture
- linuxKernel.packages.linux_xanmod.netatop
- linuxKernel.packages.linux_xanmod.nvidia_x11
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470
- linuxKernel.packages.linux_xanmod.nvidiabl
- linuxKernel.packages.linux_xanmod.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_xanmod.openafs
- linuxKernel.packages.linux_xanmod.openafs_1_9
- linuxKernel.packages.linux_xanmod.openrazer
- linuxKernel.packages.linux_xanmod.perf
- linuxKernel.packages.linux_xanmod.ply
- linuxKernel.packages.linux_xanmod.r8168
- linuxKernel.packages.linux_xanmod.rr-zen_workaround
- linuxKernel.packages.linux_xanmod.rtl8188eus-aircrack
- linuxKernel.packages.linux_xanmod.rtl8192eu
- linuxKernel.packages.linux_xanmod.rtl8812au
- linuxKernel.packages.linux_xanmod.rtl8814au
- linuxKernel.packages.linux_xanmod.rtl8821au
- linuxKernel.packages.linux_xanmod.rtl8821ce
- linuxKernel.packages.linux_xanmod.rtl8821cu
- linuxKernel.packages.linux_xanmod.rtl88x2bu
- linuxKernel.packages.linux_xanmod.rtl88xxau-aircrack
- linuxKernel.packages.linux_xanmod.rtw89
- linuxKernel.packages.linux_xanmod.sysdig
- linuxKernel.packages.linux_xanmod.system76
- linuxKernel.packages.linux_xanmod.system76-acpi
- linuxKernel.packages.linux_xanmod.system76-io
- linuxKernel.packages.linux_xanmod.systemtap
- linuxKernel.packages.linux_xanmod.tmon
- linuxKernel.packages.linux_xanmod.tp_smapi
- linuxKernel.packages.linux_xanmod.turbostat
- linuxKernel.packages.linux_xanmod.tuxedo-keyboard
- linuxKernel.packages.linux_xanmod.usbip
- linuxKernel.packages.linux_xanmod.v4l2loopback
- linuxKernel.packages.linux_xanmod.v86d
- linuxKernel.packages.linux_xanmod.veikk-linux-driver
- linuxKernel.packages.linux_xanmod.vendor-reset
- linuxKernel.packages.linux_xanmod.vhba
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions
- linuxKernel.packages.linux_xanmod.x86_energy_perf_policy
- linuxKernel.packages.linux_xanmod.xpadneo
- linuxKernel.packages.linux_xanmod.zenpower
- linuxKernel.packages.linux_xanmod.zfs (linuxKernel.packages.linux_xanmod.zfsUnstable)
