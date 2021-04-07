From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.11.10 -> 5.11.12
Date: Wed, 07 Apr 2021 22:29:24 +0000
Message-ID: <118762.c815303713@nixpkgs.nixlore.dev>
In-Reply-To: <118762@nixpkgs.nixlore.dev>
References: <118762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118762#issuecomment-815303713
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118762` at 9c529802 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

- linuxPackages_xanmod.perf <https://gist.github.com/88205058693a50c3d12e80a41a494d0d>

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

Result of `nixpkgs-review pr 118762` at 9c529802 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  21 packages failed to build:

- linuxPackages_xanmod.amdgpu-pro <https://gist.github.com/05970d62d73edc29189fc1a3f21247d9>
- linuxPackages_xanmod.anbox <https://gist.github.com/256d5eb6fbcea35abfb6dfb2dfadfac0>
- linuxPackages_xanmod.chipsec <https://gist.github.com/fe777b1efd9af5a40df3ac11cc6c8f27>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/d3700126c236f655506acdf4db69dce5>
- linuxPackages_xanmod.ena <https://gist.github.com/64b5250a0dfa9e25124ebd1bf809592b>
- linuxPackages_xanmod.evdi <https://gist.github.com/a471f3bdf8d9e192363707a9a5844559>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/95db95c9d1feb4210dc660152da4d58e>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/1d95532578404965e367e9de646023a9>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/00a0e3dd94596ea149af05cad3c65be6>
- linuxPackages_xanmod.nvidia_x11_beta <https://gist.github.com/31fd609527705c710c90b9686b40be44>
- linuxPackages_xanmod.nvidia_x11_legacy340 <https://gist.github.com/4a92783d3cd02bc9cb810d622183891e>
- linuxPackages_xanmod.nvidia_x11_legacy390 <https://gist.github.com/a7584b65c4652a70076ad26929e2d52b>
- linuxPackages_xanmod.nvidia_x11_vulkan_beta <https://gist.github.com/f5f4a1e62a977b27d780d0f6c8d4cb25>
- linuxPackages_xanmod.perf <https://gist.github.com/1fd8e9c42c33bd63c322c89034bb88ff>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/10ef5b4d287e81d8d194e0426dd0bf7d>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/da0124cf7503a46ed991fc7a8c6d39b8>
- linuxPackages_xanmod.rtl8814au <https://gist.github.com/1e63396d2d8e37723d695c1fa4961509>
- linuxPackages_xanmod.rtl8821au <https://gist.github.com/94bf6a8c45f0100fef4e0310acfed0a6>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/bfbf5d5a3c8e27d8d4c6fa55296a07a4>
- linuxPackages_xanmod.rtl88xxau-aircrack <https://gist.github.com/7681d294f08109ef7bdf08a78bd335c4>
- linuxPackages_xanmod.virtualboxGuestAdditions <https://gist.github.com/3a2cdeaf38d0d186c6eb74ff6e68ebfe>

  3 packages skipped due to time constraints:

- linuxPackages_xanmod.dpdk
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9

  49 packages built successfully:

- linuxPackages_xanmod.acpi_call
- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.asus-wmi-sensors
- linuxPackages_xanmod.batman_adv
- linuxPackages_xanmod.bbswitch
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.bpftrace
- linuxPackages_xanmod.broadcom_sta
- linuxPackages_xanmod.can-isotp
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
