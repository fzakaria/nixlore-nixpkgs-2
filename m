From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.13.0 -> 5.13.1
Date: Thu, 08 Jul 2021 11:39:50 +0000
Message-ID: <129615.c876367726@nixpkgs.nixlore.dev>
In-Reply-To: <129615@nixpkgs.nixlore.dev>
References: <129615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129615#issuecomment-876367726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 129615` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

9 packages marked as broken and skipped:

- linuxPackages_xanmod.anbox
- linuxPackages_xanmod.ixgbevf
- linuxPackages_xanmod.mxu11x0
- linuxPackages_xanmod.ndiswrapper
- linuxPackages_xanmod.phc-intel
- linuxPackages_xanmod.r8125
- linuxPackages_xanmod.rtl8723bs
- linuxPackages_xanmod.sch_cake
- linuxPackages_xanmod.tbs

  2 packages failed to build and already failed to build on hydra master:

- linuxPackages_xanmod.perf: log was empty
- linuxPackages_xanmod.virtualboxGuestAdditions: log was empty

  8 packages failed to build and are new build failures:

- linuxPackages_xanmod.amdgpu-pro: log was empty
- linuxPackages_xanmod.evdi: log was empty
- linuxPackages_xanmod.nvidia_x11: log was empty
- linuxPackages_xanmod.nvidia_x11_beta: log was empty
- linuxPackages_xanmod.nvidia_x11_legacy340: log was empty
- linuxPackages_xanmod.nvidia_x11_legacy390: log was empty
- linuxPackages_xanmod.nvidia_x11_vulkan_beta: log was empty
- linuxPackages_xanmod.rtl8821ce: log was empty

70 packages built:

- linuxPackages_xanmod.acpi_call
- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.apfs
- linuxPackages_xanmod.asus-wmi-sensors
- linuxPackages_xanmod.batman_adv
- linuxPackages_xanmod.bbswitch
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.bpftrace
- linuxPackages_xanmod.broadcom_sta
- linuxPackages_xanmod.can-isotp
- linuxPackages_xanmod.chipsec
- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.cryptodev
- linuxPackages_xanmod.ddcci-driver
- linuxPackages_xanmod.digimend
- linuxPackages_xanmod.dpdk-kmods
- linuxPackages_xanmod.ena
- linuxPackages_xanmod.facetimehd
- linuxPackages_xanmod.fwts-efi-runtime
- linuxPackages_xanmod.gcadapter-oc-kmod
- linuxPackages_xanmod.hid-nintendo
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.intel-speed-select
- linuxPackages_xanmod.isgx
- linuxPackages_xanmod.it87
- linuxPackages_xanmod.jool
- linux_xanmod (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.kvmfr
- linuxPackages_xanmod.lttng-modules
- linuxPackages_xanmod.mba6x_bl
- linuxPackages_xanmod.mbp2018-bridge-drv
- linuxPackages_xanmod.mwprocapture
- linuxPackages_xanmod.netatop
- linuxPackages_xanmod.nvidiabl
- linuxPackages_xanmod.oci-seccomp-bpf-hook
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9
- linuxPackages_xanmod.openrazer
- linuxPackages_xanmod.ply
- linuxPackages_xanmod.r8168
- linuxPackages_xanmod.rtl8188eus-aircrack
- linuxPackages_xanmod.rtl8192eu
- linuxPackages_xanmod.rtl8812au
- linuxPackages_xanmod.rtl8814au
- linuxPackages_xanmod.rtl8821au
- linuxPackages_xanmod.rtl8821cu
- linuxPackages_xanmod.rtl88x2bu
- linuxPackages_xanmod.rtl88xxau-aircrack
- linuxPackages_xanmod.rtw88 (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.rtw89
- linuxPackages_xanmod.sysdig
- linuxPackages_xanmod.system76
- linuxPackages_xanmod.system76-acpi
- linuxPackages_xanmod.system76-io
- linuxPackages_xanmod.systemtap
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.tp_smapi
- linuxPackages_xanmod.turbostat
- linuxPackages_xanmod.tuxedo-keyboard
- linuxPackages_xanmod.usbip
- linuxPackages_xanmod.v4l2loopback
- linuxPackages_xanmod.v86d
- linuxPackages_xanmod.veikk-linux-driver
- linuxPackages_xanmod.vendor-reset
- linuxPackages_xanmod.vhba
- linuxPackages_xanmod.virtualbox
- linuxPackages_xanmod.x86_energy_perf_policy
- linuxPackages_xanmod.xpadneo
- linuxPackages_xanmod.zenpower
- linuxPackages_xanmod.zfs (linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)
