From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx: 5.9.16 -> 5.10.5
Date: Thu, 07 Jan 2021 10:59:24 +0000
Message-ID: <108647.c756045561@nixpkgs.nixlore.dev>
In-Reply-To: <108647@nixpkgs.nixlore.dev>
References: <108647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108647#issuecomment-756045561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108647` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages marked as broken and skipped:

- linuxPackages_lqx.ixgbevf
- linuxPackages_lqx.lttng-modules
- linuxPackages_lqx.ndiswrapper
- linuxPackages_lqx.nvidia_x11_legacy304
- linuxPackages_lqx.phc-intel
- linuxPackages_lqx.rtl8723bs
- linuxPackages_lqx.sch_cake
- linuxPackages_lqx.tbs

  73 packages failed to build and are new build failures:

- linuxPackages_lqx.acpi_call: log was empty
- linuxPackages_lqx.akvcam: log was empty
- linuxPackages_lqx.amdgpu-pro: log was empty
- linuxPackages_lqx.anbox: log was empty
- linuxPackages_lqx.asus-wmi-sensors: log was empty
- linuxPackages_lqx.batman_adv: log was empty
- linuxPackages_lqx.bbswitch: log was empty
- linuxPackages_lqx.bcc: log was empty
- linuxPackages_lqx.bpftrace: log was empty
- linuxPackages_lqx.broadcom_sta: log was empty
- linuxPackages_lqx.can-isotp: log was empty
- linuxPackages_lqx.chipsec: log was empty
- linuxPackages_lqx.cryptodev: log was empty
- linuxPackages_lqx.ddcci-driver: log was empty
- linuxPackages_lqx.digimend: log was empty
- linuxPackages_lqx.dpdk: log was empty
- linuxPackages_lqx.ena: log was empty
- linuxPackages_lqx.evdi: log was empty
- linuxPackages_lqx.facetimehd: log was empty
- linuxPackages_lqx.fwts-efi-runtime: log was empty
- linuxPackages_lqx.gcadapter-oc-kmod: log was empty
- linuxPackages_lqx.it87: log was empty
- linuxPackages_lqx.jool: log was empty
- linux_lqx: log was empty
- (linuxPackages_lqx.kernel): log was empty
- linuxPackages_lqx.mba6x_bl: log was empty
- linuxPackages_lqx.mwprocapture: log was empty
- linuxPackages_lqx.mxu11x0: log was empty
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
- linuxPackages_lqx.openafs_1_9: log was empty
- linuxPackages_lqx.openrazer: log was empty
- linuxPackages_lqx.perf: log https://hastebin.com/raw/esaduwuhud <https://hastebin.com/raw/esaduwuhud>
- linuxPackages_lqx.r8125: log was empty
- linuxPackages_lqx.r8168: log was empty
- linuxPackages_lqx.rtl8192eu: log was empty
- linuxPackages_lqx.rtl8812au: log was empty
- linuxPackages_lqx.rtl8814au: log was empty
- linuxPackages_lqx.rtl8821au: log was empty
- linuxPackages_lqx.rtl8821ce: log was empty
- linuxPackages_lqx.rtl8821cu: log was empty
- linuxPackages_lqx.rtl88x2bu: log was empty
- linuxPackages_lqx.rtl88xxau-aircrack: log was empty
- linuxPackages_lqx.rtlwifi_new: log was empty
- linuxPackages_lqx.sysdig: log was empty
- linuxPackages_lqx.system76: log was empty
- linuxPackages_lqx.system76-acpi: log was empty
- linuxPackages_lqx.system76-io: log was empty
- linuxPackages_lqx.systemtap: log was empty
- linuxPackages_lqx.tmon: log was empty
- linuxPackages_lqx.tp_smapi: log was empty
- linuxPackages_lqx.turbostat: log was empty
- linuxPackages_lqx.tuxedo-keyboard: log was empty
- linuxPackages_lqx.usbip: log was empty
- linuxPackages_lqx.v4l2loopback: log was empty
- linuxPackages_lqx.v86d: log was empty
- linuxPackages_lqx.vhba: log was empty
- linuxPackages_lqx.virtualbox: log was empty
- linuxPackages_lqx.virtualboxGuestAdditions: log was empty
- linuxPackages_lqx.x86_energy_perf_policy: log was empty
- linuxPackages_lqx.xpadneo: log was empty
- linuxPackages_lqx.zenpower: log was empty
- linuxPackages_lqx.zfs: log was empty
- (linuxPackages_lqx.zfsStable: log was empty
- ,linuxPackages_lqx.zfsUnstable): log was empty

4 packages built:

- linuxPackages_lqx.cpupower
- linuxPackages_lqx.hyperv-daemons
- linuxPackages_lqx.intel-speed-select
- linuxPackages_lqx.ply
