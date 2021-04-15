From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.11.13 -> 5.11.14
Date: Thu, 15 Apr 2021 14:08:01 +0000
Message-ID: <119533.c820450500@nixpkgs.nixlore.dev>
In-Reply-To: <119533@nixpkgs.nixlore.dev>
References: <119533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119533#issuecomment-820450500
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119533` at fc0daf4b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  48 packages marked as broken and skipped:

- linuxPackages_xanmod.acpi_call
- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.anbox
- linuxPackages_xanmod.batman_adv
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.can-isotp
- linuxPackages_xanmod.cryptodev
- linuxPackages_xanmod.ddcci-driver
- linuxPackages_xanmod.digimend
- linuxPackages_xanmod.dpdk
- ...

  1 package failed to build:

- linuxPackages_xanmod.perf <https://gist.github.com/0e1c65e6cc409c53de7a8da9a462f13f>

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/kernel/manual-config.nix:288:9:
```
    |
288 |         license = lib.licenses.gpl2;
    |         ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119533` at fc0daf4b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  19 packages failed to build:

- linuxPackages_xanmod.amdgpu-pro <https://gist.github.com/5ccc3e036c62972ea153e71f7234f3ad>
- linuxPackages_xanmod.anbox <https://gist.github.com/0c0d243579b3b79b887f12e0dfe3908a>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/bb681e2a792323d41dc68113fef071f3>
- linuxPackages_xanmod.ena <https://gist.github.com/c7143add93a7212cec9838051831e690>
- linuxPackages_xanmod.evdi <https://gist.github.com/ebbf9ad36e46ee263f5743e420710372>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/da651f903adae1af5e74c5aa3917de1f>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/48d05966192e42e287a729be7fd73be7>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/6bb322fff76bc18e8d310e79a4e6c8ce>
- linuxPackages_xanmod.nvidia_x11_beta <https://gist.github.com/e7e4c4666218014975fe0cb58e27cddb>
- linuxPackages_xanmod.nvidia_x11_legacy340 <https://gist.github.com/ebc873da814a85a0da83e1d078d057dc>
- linuxPackages_xanmod.nvidia_x11_legacy390 <https://gist.github.com/4d6be0952679b7f7fae0feb23ba8f136>
- linuxPackages_xanmod.nvidia_x11_vulkan_beta <https://gist.github.com/c9415fa6958af403ea5fd1d25cdfbfb3>
- linuxPackages_xanmod.perf <https://gist.github.com/bad135085347e8b4eb6cb65850142ce4>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/4692a73c147051a54f1d73a3614ecf31>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/5ff8062386fe89650f65c83bd1606aa8>
- linuxPackages_xanmod.rtl8814au <https://gist.github.com/085fc118971316c8985949882417f3e0>
- linuxPackages_xanmod.rtl8821au <https://gist.github.com/d12ec7a084658cab588709dfeba003db>
- linuxPackages_xanmod.rtl88xxau-aircrack <https://gist.github.com/e09dfd330c26564e88945b530f8b48a5>
- linuxPackages_xanmod.virtualboxGuestAdditions <https://gist.github.com/58ce18ed5f783d49f8018e22d1db36ee>

  3 packages skipped due to time constraints:

- linuxPackages_xanmod.dpdk
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9

  52 packages built successfully:

- linuxPackages_xanmod.acpi_call
- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.asus-wmi-sensors
- linuxPackages_xanmod.batman_adv
- linuxPackages_xanmod.bbswitch
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.bpftrace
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
- linuxPackages_xanmod.oci-seccomp-bpf-hook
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

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/kernel/manual-config.nix:288:9:
```
    |
288 |         license = lib.licenses.gpl2;
    |         ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
