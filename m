From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_zen: 5.8.13 -> 5.9.3
Date: Wed, 28 Oct 2020 11:13:53 +0000
Message-ID: <100645.r518552620@nixpkgs.nixlore.dev>
In-Reply-To: <100645@nixpkgs.nixlore.dev>
References: <100645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100645#pullrequestreview-518552620
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 100645` [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxPackages_zen.ixgbevf
- linuxPackages_zen.lttng-modules
- linuxPackages_zen.nvidia_x11_legacy304
- linuxPackages_zen.openafs
- linuxPackages_zen.phc-intel
- linuxPackages_zen.rtl8723bs
- linuxPackages_zen.sch_cake
- linuxPackages_zen.tbs

  20 packages failed to build:

- linuxPackages_zen.amdgpu-pro
- linuxPackages_zen.anbox
- linuxPackages_zen.broadcom_sta
- linuxPackages_zen.chipsec
- linuxPackages_zen.cryptodev
- linuxPackages_zen.dpdk
- linuxPackages_zen.ena
- linuxPackages_zen.evdi
- linuxPackages_zen.mwprocapture
- linuxPackages_zen.mxu11x0
- linuxPackages_zen.ndiswrapper
- linuxPackages_zen.nvidia_x11_legacy340
- linuxPackages_zen.nvidia_x11_legacy390
- linuxPackages_zen.nvidia_x11_vulkan_beta
- linuxPackages_zen.openafs_1_8
- linuxPackages_zen.r8168
- linuxPackages_zen.rtl8814au
- linuxPackages_zen.rtl8821au
- linuxPackages_zen.rtl88xxau-aircrack
- linuxPackages_zen.rtlwifi_new

  51 packages built:

- linuxPackages_zen.acpi_call
- linuxPackages_zen.asus-wmi-sensors
- linuxPackages_zen.batman_adv
- linuxPackages_zen.bbswitch
- linuxPackages_zen.bcc
- linuxPackages_zen.bpftrace
- linuxPackages_zen.can-isotp
- linuxPackages_zen.cpupower
- linuxPackages_zen.ddcci-driver
- linuxPackages_zen.digimend
- linuxPackages_zen.facetimehd
- linuxPackages_zen.fwts-efi-runtime
- linuxPackages_zen.hyperv-daemons
- linuxPackages_zen.intel-speed-select
- linuxPackages_zen.it87
- linuxPackages_zen.jool
- linux_zen (linuxPackages_zen.kernel)
- linuxPackages_zen.mba6x_bl
- linuxPackages_zen.netatop
- linuxPackages_zen.nvidia_x11 (linuxPackages_zen.nvidia_x11_beta)
- linuxPackages_zen.nvidiabl
- linuxPackages_zen.oci-seccomp-bpf-hook
- linuxPackages_zen.openrazer
- linuxPackages_zen.perf
- linuxPackages_zen.ply
- linuxPackages_zen.r8125
- linuxPackages_zen.rtl8192eu
- linuxPackages_zen.rtl8812au
- linuxPackages_zen.rtl8821ce
- linuxPackages_zen.rtl8821cu
- linuxPackages_zen.rtl88x2bu
- linuxPackages_zen.sysdig
- linuxPackages_zen.system76
- linuxPackages_zen.system76-acpi
- linuxPackages_zen.system76-io
- linuxPackages_zen.systemtap
- linuxPackages_zen.tmon
- linuxPackages_zen.tp_smapi
- linuxPackages_zen.turbostat
- linuxPackages_zen.tuxedo-keyboard
- linuxPackages_zen.usbip
- linuxPackages_zen.v4l2loopback
- linuxPackages_zen.v86d
- linuxPackages_zen.vhba
- linuxPackages_zen.virtualbox
- linuxPackages_zen.virtualboxGuestAdditions
- linuxPackages_zen.x86_energy_perf_policy
- linuxPackages_zen.xpadneo
- linuxPackages_zen.zenpower
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable)
- linuxPackages_zen.zfsUnstable

Didn't test this precise version but 5.9.1-zen2 works on my machine with ZFS and Nvidia.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
