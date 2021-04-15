From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.11.13 -> 5.11.14
Date: Thu, 15 Apr 2021 21:19:28 +0000
Message-ID: <119533.c820738346@nixpkgs.nixlore.dev>
In-Reply-To: <119533@nixpkgs.nixlore.dev>
References: <119533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119533#issuecomment-820738346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119533` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

10 packages marked as broken and skipped:

- linuxPackages_xanmod.isgx
- linuxPackages_xanmod.ixgbevf
- linuxPackages_xanmod.lttng-modules
- linuxPackages_xanmod.ndiswrapper
- linuxPackages_xanmod.nvidia_x11_legacy304
- linuxPackages_xanmod.phc-intel
- linuxPackages_xanmod.r8125
- linuxPackages_xanmod.rtl8723bs
- linuxPackages_xanmod.sch_cake
- linuxPackages_xanmod.tbs

  15 packages failed to build and already failed to build on hydra master:

- linuxPackages_xanmod.anbox: log was empty
- linuxPackages_xanmod.cryptodev: log was empty
- linuxPackages_xanmod.dpdk: log was empty
- linuxPackages_xanmod.ena: log was empty
- linuxPackages_xanmod.evdi: log was empty
- linuxPackages_xanmod.mbp2018-bridge-drv: log was empty
- linuxPackages_xanmod.mxu11x0: log was empty
- linuxPackages_xanmod.openafs_1_9: log was empty
- linuxPackages_xanmod.perf: log was empty
- linuxPackages_xanmod.rtl8192eu: log was empty
- linuxPackages_xanmod.rtl8812au: log was empty
- linuxPackages_xanmod.rtl8814au: log was empty
- linuxPackages_xanmod.rtl8821au: log was empty
- linuxPackages_xanmod.rtl88xxau-aircrack: log was empty
- linuxPackages_xanmod.virtualboxGuestAdditions: log was empty

  9 packages failed to build and are new build failures:

- linuxPackages_xanmod.amdgpu-pro: log was empty
- linuxPackages_xanmod.bcc: log was empty
- linuxPackages_xanmod.bpftrace: log was empty
- linuxPackages_xanmod.mwprocapture: log was empty
- linuxPackages_xanmod.nvidia_x11_beta: log was empty
- linuxPackages_xanmod.nvidia_x11_legacy340: log was empty
- linuxPackages_xanmod.nvidia_x11_legacy390: log was empty
- linuxPackages_xanmod.nvidia_x11_vulkan_beta: log was empty
- linuxPackages_xanmod.oci-seccomp-bpf-hook: log was empty

50 packages built:

- linuxPackages_xanmod.acpi_call
- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.asus-wmi-sensors
- linuxPackages_xanmod.batman_adv
- linuxPackages_xanmod.bbswitch
- linuxPackages_xanmod.broadcom_sta
- linuxPackages_xanmod.can-isotp
- linuxPackages_xanmod.chipsec
- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.ddcci-driver
- linuxPackages_xanmod.digimend
- linuxPackages_xanmod.facetimehd
- linuxPackages_xanmod.fwts-efi-runtime
- linuxPackages_xanmod.gcadapter-oc-kmod
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.intel-speed-select
- linuxPackages_xanmod.it87
- linuxPackages_xanmod.jool
- linux_xanmod (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.mba6x_bl
- linuxPackages_xanmod.netatop
- linuxPackages_xanmod.nvidia_x11
- linuxPackages_xanmod.nvidiabl
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openrazer
- linuxPackages_xanmod.ply
- linuxPackages_xanmod.r8168
- linuxPackages_xanmod.rtl8821ce
- linuxPackages_xanmod.rtl8821cu
- linuxPackages_xanmod.rtl88x2bu
- linuxPackages_xanmod.rtw88 (linuxPackages_xanmod.rtlwifi_new)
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
- linuxPackages_xanmod.vendor-reset
- linuxPackages_xanmod.vhba
- linuxPackages_xanmod.virtualbox
- linuxPackages_xanmod.x86_energy_perf_policy
- linuxPackages_xanmod.xpadneo
- linuxPackages_xanmod.zenpower
- linuxPackages_xanmod.zfs (linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)
