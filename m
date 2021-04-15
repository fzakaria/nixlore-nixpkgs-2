From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-kernels: 5.11.13 -> 5.11.14
Date: Thu, 15 Apr 2021 21:14:37 +0000
Message-ID: <119520.c820735771@nixpkgs.nixlore.dev>
In-Reply-To: <119520@nixpkgs.nixlore.dev>
References: <119520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119520#issuecomment-820735771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119520` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

20 packages marked as broken and skipped:

- linuxPackages_lqx.isgx
- linuxPackages_lqx.ixgbevf
- linuxPackages_lqx.lttng-modules
- linuxPackages_lqx.ndiswrapper
- linuxPackages_lqx.nvidia_x11_legacy304
- linuxPackages_lqx.phc-intel
- linuxPackages_lqx.r8125
- linuxPackages_lqx.rtl8723bs
- linuxPackages_lqx.sch_cake
- linuxPackages_lqx.tbs
- linuxPackages_zen.isgx
- linuxPackages_zen.ixgbevf
- linuxPackages_zen.lttng-modules
- linuxPackages_zen.ndiswrapper
- linuxPackages_zen.nvidia_x11_legacy304
- linuxPackages_zen.phc-intel
- linuxPackages_zen.r8125
- linuxPackages_zen.rtl8723bs
- linuxPackages_zen.sch_cake
- linuxPackages_zen.tbs

  28 packages failed to build and already failed to build on hydra master:

- linuxPackages_lqx.anbox: log was empty
- linuxPackages_lqx.cryptodev: log was empty
- linuxPackages_lqx.dpdk: log was empty
- linuxPackages_lqx.ena: log was empty
- linuxPackages_lqx.evdi: log was empty
- linuxPackages_lqx.mbp2018-bridge-drv: log was empty
- linuxPackages_lqx.mxu11x0: log was empty
- linuxPackages_lqx.openafs_1_9: log was empty
- linuxPackages_lqx.rtl8192eu: log was empty
- linuxPackages_lqx.rtl8812au: log was empty
- linuxPackages_lqx.rtl8814au: log was empty
- linuxPackages_lqx.rtl8821au: log was empty
- linuxPackages_lqx.rtl88xxau-aircrack: log was empty
- linuxPackages_lqx.virtualboxGuestAdditions: log was empty
- linuxPackages_zen.anbox: log was empty
- linuxPackages_zen.cryptodev: log was empty
- linuxPackages_zen.dpdk: log was empty
- linuxPackages_zen.ena: log was empty
- linuxPackages_zen.evdi: log was empty
- linuxPackages_zen.mbp2018-bridge-drv: log was empty
- linuxPackages_zen.mxu11x0: log was empty
- linuxPackages_zen.openafs_1_9: log was empty
- linuxPackages_zen.rtl8192eu: log was empty
- linuxPackages_zen.rtl8812au: log was empty
- linuxPackages_zen.rtl8814au: log was empty
- linuxPackages_zen.rtl8821au: log was empty
- linuxPackages_zen.rtl88xxau-aircrack: log was empty
- linuxPackages_zen.virtualboxGuestAdditions: log was empty

  63 packages failed to build and are new build failures:

- linuxPackages_lqx.acpi_call: log was empty
- linuxPackages_lqx.akvcam: log was empty
- linuxPackages_lqx.amdgpu-pro: log was empty
- linuxPackages_lqx.asus-wmi-sensors: log was empty
- linuxPackages_lqx.batman_adv: log was empty
- linuxPackages_lqx.bbswitch: log was empty
- linuxPackages_lqx.bcc: log was empty
- linuxPackages_lqx.bpftrace: log was empty
- linuxPackages_lqx.broadcom_sta: log was empty
- linuxPackages_lqx.can-isotp: log was empty
- linuxPackages_lqx.chipsec: log was empty
- linuxPackages_lqx.ddcci-driver: log was empty
- linuxPackages_lqx.digimend: log was empty
- linuxPackages_lqx.facetimehd: log was empty
- linuxPackages_lqx.fwts-efi-runtime: log was empty
- linuxPackages_lqx.gcadapter-oc-kmod: log was empty
- linuxPackages_lqx.it87: log was empty
- linuxPackages_lqx.jool: log was empty
- linux_lqx: log was empty
- (linuxPackages_lqx.kernel): log was empty
- linuxPackages_lqx.mba6x_bl: log was empty
- linuxPackages_lqx.mwprocapture: log was empty
- linuxPackages_lqx.netatop: log was empty
- linuxPackages_lqx.nvidia_x11: log was empty
- linuxPackages_lqx.nvidia_x11_beta: log was empty
- linuxPackages_lqx.nvidia_x11_legacy340: log was empty
- linuxPackages_lqx.nvidia_x11_legacy390: log was empty
- linuxPackages_lqx.nvidia_x11_vulkan_beta: log was empty
- linuxPackages_lqx.nvidiabl: log was empty
- linuxPackages_lqx.oci-seccomp-bpf-hook: log was empty
- linuxPackages_lqx.openafs: log was empty
- (linuxPackages_lqx.openafs_1_8): log was empty
- linuxPackages_lqx.openrazer: log was empty
- linuxPackages_lqx.r8168: log was empty
- linuxPackages_lqx.rtl8821ce: log was empty
- linuxPackages_lqx.rtl8821cu: log was empty
- linuxPackages_lqx.rtl88x2bu: log was empty
- linuxPackages_lqx.rtw88: log was empty
- (linuxPackages_lqx.rtlwifi_new): log was empty
- linuxPackages_lqx.sysdig: log was empty
- linuxPackages_lqx.system76: log was empty
- linuxPackages_lqx.system76-acpi: log was empty
- linuxPackages_lqx.system76-io: log was empty
- linuxPackages_lqx.systemtap: log was empty
- linuxPackages_lqx.tp_smapi: log was empty
- linuxPackages_lqx.tuxedo-keyboard: log was empty
- linuxPackages_lqx.v4l2loopback: log was empty
- linuxPackages_lqx.v86d: log was empty
- linuxPackages_lqx.vendor-reset: log was empty
- linuxPackages_lqx.vhba: log was empty
- linuxPackages_lqx.virtualbox: log was empty
- linuxPackages_lqx.xpadneo: log was empty
- linuxPackages_lqx.zenpower: log was empty
- linuxPackages_lqx.zfs: log was empty
- (linuxPackages_lqx.zfsStable: log was empty
- ,linuxPackages_lqx.zfsUnstable): log was empty
- linuxPackages_zen.amdgpu-pro: log was empty
- linuxPackages_zen.cpupower: log was empty
- linuxPackages_zen.mwprocapture: log was empty
- linuxPackages_zen.nvidia_x11_beta: log was empty
- linuxPackages_zen.nvidia_x11_legacy340: log was empty
- linuxPackages_zen.nvidia_x11_legacy390: log was empty
- linuxPackages_zen.nvidia_x11_vulkan_beta: log was empty

62 packages built:

- linuxPackages_lqx.cpupower
- linuxPackages_lqx.hyperv-daemons
- linuxPackages_lqx.intel-speed-select
- linuxPackages_lqx.perf
- linuxPackages_lqx.ply
- linuxPackages_lqx.tmon
- linuxPackages_lqx.turbostat
- linuxPackages_lqx.usbip
- linuxPackages_lqx.x86_energy_perf_policy
- linuxPackages_zen.acpi_call
- linuxPackages_zen.akvcam
- linuxPackages_zen.asus-wmi-sensors
- linuxPackages_zen.batman_adv
- linuxPackages_zen.bbswitch
- linuxPackages_zen.bcc
- linuxPackages_zen.bpftrace
- linuxPackages_zen.broadcom_sta
- linuxPackages_zen.can-isotp
- linuxPackages_zen.chipsec
- linuxPackages_zen.ddcci-driver
- linuxPackages_zen.digimend
- linuxPackages_zen.facetimehd
- linuxPackages_zen.fwts-efi-runtime
- linuxPackages_zen.gcadapter-oc-kmod
- linuxPackages_zen.hyperv-daemons
- linuxPackages_zen.intel-speed-select
- linuxPackages_zen.it87
- linuxPackages_zen.jool
- linux_zen (linuxPackages_zen.kernel)
- linuxPackages_zen.mba6x_bl
- linuxPackages_zen.netatop
- linuxPackages_zen.nvidia_x11
- linuxPackages_zen.nvidiabl
- linuxPackages_zen.oci-seccomp-bpf-hook
- linuxPackages_zen.openafs (linuxPackages_zen.openafs_1_8)
- linuxPackages_zen.openrazer
- linuxPackages_zen.perf
- linuxPackages_zen.ply
- linuxPackages_zen.r8168
- linuxPackages_zen.rtl8821ce
- linuxPackages_zen.rtl8821cu
- linuxPackages_zen.rtl88x2bu
- linuxPackages_zen.rtw88 (linuxPackages_zen.rtlwifi_new)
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
- linuxPackages_zen.vendor-reset
- linuxPackages_zen.vhba
- linuxPackages_zen.virtualbox
- linuxPackages_zen.x86_energy_perf_policy
- linuxPackages_zen.xpadneo
- linuxPackages_zen.zenpower
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)
