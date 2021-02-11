From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: init at 5.11.10
Date: Thu, 11 Feb 2021 05:55:09 +0000
Message-ID: <112715.c777219133@nixpkgs.nixlore.dev>
In-Reply-To: <112715@nixpkgs.nixlore.dev>
References: <112715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112715#issuecomment-777219133
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112715` at 2f60b3be run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxPackages_xanmod.ixgbevf
- linuxPackages_xanmod.lttng-modules
- linuxPackages_xanmod.ndiswrapper
- linuxPackages_xanmod.nvidia_x11_legacy304
- linuxPackages_xanmod.phc-intel
- linuxPackages_xanmod.r8125
- linuxPackages_xanmod.rtl8723bs
- linuxPackages_xanmod.sch_cake
- linuxPackages_xanmod.tbs

  64 packages failed to build:

- linuxPackages_xanmod.acpi_call
- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.amdgpu-pro
- linuxPackages_xanmod.anbox
- linuxPackages_xanmod.asus-wmi-sensors
- linuxPackages_xanmod.batman_adv
- linuxPackages_xanmod.bbswitch
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.bpftrace
- linuxPackages_xanmod.broadcom_sta
- linuxPackages_xanmod.can-isotp
- linuxPackages_xanmod.chipsec
- linuxPackages_xanmod.cryptodev
- linuxPackages_xanmod.ddcci-driver
- linuxPackages_xanmod.digimend
- linuxPackages_xanmod.dpdk
- linuxPackages_xanmod.ena
- linuxPackages_xanmod.evdi
- linuxPackages_xanmod.facetimehd
- linuxPackages_xanmod.fwts-efi-runtime
- linuxPackages_xanmod.gcadapter-oc-kmod
- linuxPackages_xanmod.it87
- linuxPackages_xanmod.jool
- linux_xanmod <https://gist.github.com/160d6055567339af4d39c30bf560fb5a> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.mba6x_bl
- linuxPackages_xanmod.mwprocapture
- linuxPackages_xanmod.mxu11x0
- linuxPackages_xanmod.netatop
- linuxPackages_xanmod.nvidia_x11
- linuxPackages_xanmod.nvidia_x11_beta
- linuxPackages_xanmod.nvidia_x11_legacy340
- linuxPackages_xanmod.nvidia_x11_legacy390
- linuxPackages_xanmod.nvidia_x11_vulkan_beta
- linuxPackages_xanmod.nvidiabl
- linuxPackages_xanmod.oci-seccomp-bpf-hook
- linuxPackages_xanmod.odp-dpdk <https://gist.github.com/5d2b91d881d856b53fbef765c1b144bf>
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9
- linuxPackages_xanmod.openrazer
- linuxPackages_xanmod.r8168
- linuxPackages_xanmod.rtl8192eu
- linuxPackages_xanmod.rtl8812au
- linuxPackages_xanmod.rtl8814au
- linuxPackages_xanmod.rtl8821au
- linuxPackages_xanmod.rtl8821ce
- linuxPackages_xanmod.rtl8821cu
- linuxPackages_xanmod.rtl88x2bu
- linuxPackages_xanmod.rtl88xxau-aircrack
- linuxPackages_xanmod.rtlwifi_new
- linuxPackages_xanmod.sysdig
- linuxPackages_xanmod.system76
- linuxPackages_xanmod.system76-acpi
- linuxPackages_xanmod.system76-io
- linuxPackages_xanmod.systemtap
- linuxPackages_xanmod.tp_smapi
- linuxPackages_xanmod.tuxedo-keyboard
- linuxPackages_xanmod.v4l2loopback
- linuxPackages_xanmod.v86d
- linuxPackages_xanmod.vhba
- linuxPackages_xanmod.virtualbox
- linuxPackages_xanmod.virtualboxGuestAdditions
- linuxPackages_xanmod.xpadneo
- linuxPackages_xanmod.zenpower
- linuxPackages_xanmod.zfs (linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)

  11 packages built:

- linuxPackages_xanmod.cpupower <https://gist.github.com/e7c02bedc2300ac6d241260f6dd5b7a9>
- linuxPackages_xanmod.hyperv-daemons <https://gist.github.com/9df2fd4f9da931d0bed3169daa1b906c>
- linuxPackages_xanmod.intel-speed-select <https://gist.github.com/f5d13396f044f7e46f3297cacf055111>
- linuxPackages_xanmod.perf <https://gist.github.com/c77af1bdcbc9bf29fbc9d560ebcff8a7>
- linuxPackages_xanmod.pktgen
- linuxPackages_xanmod.ply <https://gist.github.com/32f8d189461f0b478fd4d5f88ce63930>
- linuxPackages_xanmod.stdenv
- linuxPackages_xanmod.tmon <https://gist.github.com/a3fc5c62125259a4ac48fde5cac53987>
- linuxPackages_xanmod.turbostat <https://gist.github.com/cf99ad5bd37463a6f77a71bf702806ae>
- linuxPackages_xanmod.usbip <https://gist.github.com/70b13086173b2bbe466eed47f0804668>
- linuxPackages_xanmod.x86_energy_perf_policy <https://gist.github.com/183033b3c40e8df398c4d77fd1c8a3eb>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/top-level/all-packages.nix:21009:5:
```
      |
21009 |     patches = config."2bwm".patches or [];
      |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/top-level/all-packages.nix:21715:5:
```
      |
21715 |     patches = config.evilwm.patches or [];
      |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/top-level/all-packages.nix:821:5:
```
    |
821 |     patches = config.st.patches or [];
    |     ^
```
