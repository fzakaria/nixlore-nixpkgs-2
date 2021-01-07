From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx: 5.9.16 -> 5.10.5
Date: Thu, 07 Jan 2021 14:43:21 +0000
Message-ID: <108647.c756158534@nixpkgs.nixlore.dev>
In-Reply-To: <108647@nixpkgs.nixlore.dev>
References: <108647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108647#issuecomment-756158534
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

  22 packages failed to build and are new build failures:

- linuxPackages_lqx.akvcam: log https://hastebin.com/raw/wujakucaki <https://hastebin.com/raw/wujakucaki>
- linuxPackages_lqx.amdgpu-pro: log https://hastebin.com/raw/ilenebazoc <https://hastebin.com/raw/ilenebazoc>
- linuxPackages_lqx.anbox: log https://hastebin.com/raw/leledigoqa <https://hastebin.com/raw/leledigoqa>
- linuxPackages_lqx.chipsec: log https://hastebin.com/raw/opinihojax <https://hastebin.com/raw/opinihojax>
- linuxPackages_lqx.cryptodev: log https://hastebin.com/raw/ujikenaxos <https://hastebin.com/raw/ujikenaxos>
- linuxPackages_lqx.dpdk: log https://hastebin.com/raw/Document exceeds maximum length. <https://hastebin.com/raw/Document exceeds maximum length.>
- linuxPackages_lqx.ena: log https://hastebin.com/raw/eminemufij <https://hastebin.com/raw/eminemufij>
- linuxPackages_lqx.mwprocapture: log https://hastebin.com/raw/megodoqajo <https://hastebin.com/raw/megodoqajo>
- linuxPackages_lqx.mxu11x0: log https://hastebin.com/raw/ocosetofip <https://hastebin.com/raw/ocosetofip>
- linuxPackages_lqx.nvidia_x11_legacy340: log https://hastebin.com/raw/eqecagaqaf <https://hastebin.com/raw/eqecagaqaf>
- linuxPackages_lqx.nvidia_x11_legacy390: log https://hastebin.com/raw/ozekevufol <https://hastebin.com/raw/ozekevufol>
- linuxPackages_lqx.oci-seccomp-bpf-hook: log https://hastebin.com/raw/exalosasib <https://hastebin.com/raw/exalosasib>
- linuxPackages_lqx.rtl8192eu: log https://hastebin.com/raw/vawodesuca <https://hastebin.com/raw/vawodesuca>
- linuxPackages_lqx.rtl8812au: log https://hastebin.com/raw/yirizepeko <https://hastebin.com/raw/yirizepeko>
- linuxPackages_lqx.rtl8814au: log https://hastebin.com/raw/yaxekafegu <https://hastebin.com/raw/yaxekafegu>
- linuxPackages_lqx.rtl8821au: log https://hastebin.com/raw/azobepixah <https://hastebin.com/raw/azobepixah>
- linuxPackages_lqx.rtl8821ce: log https://hastebin.com/raw/onimayelaj <https://hastebin.com/raw/onimayelaj>
- linuxPackages_lqx.rtl88x2bu: log https://hastebin.com/raw/kuloyofolo <https://hastebin.com/raw/kuloyofolo>
- linuxPackages_lqx.rtl88xxau-aircrack: log https://hastebin.com/raw/kodoheyuzu <https://hastebin.com/raw/kodoheyuzu>
- linuxPackages_lqx.rtlwifi_new: log https://hastebin.com/raw/bemohedesi <https://hastebin.com/raw/bemohedesi>
- linuxPackages_lqx.virtualbox: log https://hastebin.com/raw/duzimusafu <https://hastebin.com/raw/duzimusafu>
- linuxPackages_lqx.virtualboxGuestAdditions: log https://hastebin.com/raw/asoyapifix <https://hastebin.com/raw/asoyapifix>

51 packages built:

- linuxPackages_lqx.acpi_call
- linuxPackages_lqx.asus-wmi-sensors
- linuxPackages_lqx.batman_adv
- linuxPackages_lqx.bbswitch
- linuxPackages_lqx.bcc
- linuxPackages_lqx.bpftrace
- linuxPackages_lqx.broadcom_sta
- linuxPackages_lqx.can-isotp
- linuxPackages_lqx.cpupower
- linuxPackages_lqx.ddcci-driver
- linuxPackages_lqx.digimend
- linuxPackages_lqx.evdi
- linuxPackages_lqx.facetimehd
- linuxPackages_lqx.fwts-efi-runtime
- linuxPackages_lqx.gcadapter-oc-kmod
- linuxPackages_lqx.hyperv-daemons
- linuxPackages_lqx.intel-speed-select
- linuxPackages_lqx.it87
- linuxPackages_lqx.jool
- linux_lqx (linuxPackages_lqx.kernel)
- linuxPackages_lqx.mba6x_bl
- linuxPackages_lqx.netatop
- linuxPackages_lqx.nvidia_x11
- linuxPackages_lqx.nvidia_x11_beta
- linuxPackages_lqx.nvidia_x11_vulkan_beta
- linuxPackages_lqx.nvidiabl
- linuxPackages_lqx.openafs (linuxPackages_lqx.openafs_1_8)
- linuxPackages_lqx.openafs_1_9
- linuxPackages_lqx.openrazer
- linuxPackages_lqx.perf
- linuxPackages_lqx.ply
- linuxPackages_lqx.r8125
- linuxPackages_lqx.r8168
- linuxPackages_lqx.rtl8821cu
- linuxPackages_lqx.sysdig
- linuxPackages_lqx.system76
- linuxPackages_lqx.system76-acpi
- linuxPackages_lqx.system76-io
- linuxPackages_lqx.systemtap
- linuxPackages_lqx.tmon
- linuxPackages_lqx.tp_smapi
- linuxPackages_lqx.turbostat
- linuxPackages_lqx.tuxedo-keyboard
- linuxPackages_lqx.usbip
- linuxPackages_lqx.v4l2loopback
- linuxPackages_lqx.v86d
- linuxPackages_lqx.vhba
- linuxPackages_lqx.x86_energy_perf_policy
- linuxPackages_lqx.xpadneo
- linuxPackages_lqx.zenpower
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)
