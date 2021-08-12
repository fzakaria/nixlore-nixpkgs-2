From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod-rt: init at 5.13.1
Date: Thu, 12 Aug 2021 09:12:00 +0000
Message-ID: <133511.c897476472@nixpkgs.nixlore.dev>
In-Reply-To: <133511@nixpkgs.nixlore.dev>
References: <133511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133511#issuecomment-897476472
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133511` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxPackages_xanmod_rt.anbox
- linuxPackages_xanmod_rt.ixgbevf
- linuxPackages_xanmod_rt.mxu11x0
- linuxPackages_xanmod_rt.ndiswrapper
- linuxPackages_xanmod_rt.phc-intel
- linuxPackages_xanmod_rt.r8125
- linuxPackages_xanmod_rt.rtl8723bs
- linuxPackages_xanmod_rt.sch_cake
- linuxPackages_xanmod_rt.tbs

  12 packages failed to build:

- linuxPackages_xanmod_rt.amdgpu-pro
- linuxPackages_xanmod_rt.broadcom_sta
- linuxPackages_xanmod_rt.ena
- linuxPackages_xanmod_rt.nvidia_x11
- linuxPackages_xanmod_rt.nvidia_x11_beta
- linuxPackages_xanmod_rt.nvidia_x11_legacy340
- linuxPackages_xanmod_rt.nvidia_x11_legacy390
- linuxPackages_xanmod_rt.nvidia_x11_vulkan_beta
- linuxPackages_xanmod_rt.openafs (linuxPackages_xanmod_rt.openafs_1_8)
- linuxPackages_xanmod_rt.openafs_1_9
- linuxPackages_xanmod_rt.perf
- linuxPackages_xanmod_rt.zfs (linuxPackages_xanmod_rt.zfsStable ,linuxPackages_xanmod_rt.zfsUnstable)

  73 packages built:

- linuxPackages_xanmod_rt.acpi_call
- linuxPackages_xanmod_rt.akvcam
- linuxPackages_xanmod_rt.apfs
- linuxPackages_xanmod_rt.asus-wmi-sensors
- linuxPackages_xanmod_rt.batman_adv
- linuxPackages_xanmod_rt.bbswitch
- linuxPackages_xanmod_rt.bcc
- linuxPackages_xanmod_rt.bpftrace
- linuxPackages_xanmod_rt.can-isotp
- linuxPackages_xanmod_rt.chipsec
- linuxPackages_xanmod_rt.cpupower
- linuxPackages_xanmod_rt.cryptodev
- linuxPackages_xanmod_rt.ddcci-driver
- linuxPackages_xanmod_rt.digimend
- linuxPackages_xanmod_rt.dpdk-kmods
- linuxPackages_xanmod_rt.evdi
- linuxPackages_xanmod_rt.facetimehd
- linuxPackages_xanmod_rt.fwts-efi-runtime
- linuxPackages_xanmod_rt.gcadapter-oc-kmod
- linuxPackages_xanmod_rt.hid-nintendo
- linuxPackages_xanmod_rt.hyperv-daemons
- linuxPackages_xanmod_rt.intel-speed-select
- linuxPackages_xanmod_rt.isgx
- linuxPackages_xanmod_rt.it87
- linuxPackages_xanmod_rt.jool
- linux_xanmod-rt (linuxPackages_xanmod_rt.kernel)
- linuxPackages_xanmod_rt.kvmfr
- linuxPackages_xanmod_rt.lttng-modules
- linuxPackages_xanmod_rt.mba6x_bl
- linuxPackages_xanmod_rt.mbp2018-bridge-drv
- linuxPackages_xanmod_rt.mwprocapture
- linuxPackages_xanmod_rt.netatop
- linuxPackages_xanmod_rt.nvidiabl
- linuxPackages_xanmod_rt.oci-seccomp-bpf-hook
- linuxPackages_xanmod_rt.odp-dpdk
- linuxPackages_xanmod_rt.openrazer
- linuxPackages_xanmod_rt.pktgen
- linuxPackages_xanmod_rt.ply
- linuxPackages_xanmod_rt.r8168
- linuxPackages_xanmod_rt.rtl8188eus-aircrack
- linuxPackages_xanmod_rt.rtl8192eu
- linuxPackages_xanmod_rt.rtl8812au
- linuxPackages_xanmod_rt.rtl8814au
- linuxPackages_xanmod_rt.rtl8821au
- linuxPackages_xanmod_rt.rtl8821ce
- linuxPackages_xanmod_rt.rtl8821cu
- linuxPackages_xanmod_rt.rtl88x2bu
- linuxPackages_xanmod_rt.rtl88xxau-aircrack
- linuxPackages_xanmod_rt.rtw88 (linuxPackages_xanmod_rt.rtlwifi_new)
- linuxPackages_xanmod_rt.rtw89
- linuxPackages_xanmod_rt.stdenv
- linuxPackages_xanmod_rt.sysdig
- linuxPackages_xanmod_rt.system76
- linuxPackages_xanmod_rt.system76-acpi
- linuxPackages_xanmod_rt.system76-io
- linuxPackages_xanmod_rt.system76-power
- linuxPackages_xanmod_rt.systemtap
- linuxPackages_xanmod_rt.tmon
- linuxPackages_xanmod_rt.tp_smapi
- linuxPackages_xanmod_rt.turbostat
- linuxPackages_xanmod_rt.tuxedo-keyboard
- linuxPackages_xanmod_rt.usbip
- linuxPackages_xanmod_rt.v4l2loopback
- linuxPackages_xanmod_rt.v86d
- linuxPackages_xanmod_rt.veikk-linux-driver
- linuxPackages_xanmod_rt.vendor-reset
- linuxPackages_xanmod_rt.vhba
- linuxPackages_xanmod_rt.virtualbox
- linuxPackages_xanmod_rt.virtualboxGuestAdditions
- linuxPackages_xanmod_rt.x86_energy_perf_policy
- linuxPackages_xanmod_rt.xmm7360-pci
- linuxPackages_xanmod_rt.xpadneo
- linuxPackages_xanmod_rt.zenpower
