From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing: default to latest if it is newer
Date: Wed, 21 Jul 2021 18:50:45 +0000
Message-ID: <130872.c884415071@nixpkgs.nixlore.dev>
In-Reply-To: <130872@nixpkgs.nixlore.dev>
References: <130872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130872#issuecomment-884415071
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130872` at 1ed3a6ef run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- linuxPackages_testing.anbox <https://gist.github.com/b67cdab349ba933261ef9d13cbf79e05>
- linuxPackages_testing.evdi <https://gist.github.com/2bc48f48dc73739716e52a5e1291cdac>
- linuxPackages_testing.mwprocapture <https://gist.github.com/df7a67c1476c68aafff3ed2045e251ce>
- linuxPackages_testing.mxu11x0 <https://gist.github.com/a108d19b4dcf929147215cdc2d28c02b>
- linuxPackages_testing.odp-dpdk <https://gist.github.com/473128f5372acb10f5ac9c728b6d66c5>
- linuxPackages_testing.rtl8192eu <https://gist.github.com/1d71aae835961031f52afdc69439187e>
- linuxPackages_testing.rtl8723bs <https://gist.github.com/c785adba9fd29be90707c9049be927ac>
- linuxPackages_testing.rtl8821ce <https://gist.github.com/09b09c693c0b66c31669de6211f502cc>
- linuxPackages_testing.sch_cake <https://gist.github.com/a865fb3fde8bfda15301c6d1c8e2fa91>
- linuxPackages_testing.tuxedo-keyboard <https://gist.github.com/702d6d3d7563466fd7fba3379243b731>

  1 package skipped due to time constraints:

- linuxPackages_testing.openafs (linuxPackages_testing.openafs_1_8)

  43 packages built successfully:

- linuxPackages_testing.acpi_call
- linuxPackages_testing.akvcam
- linuxPackages_testing.apfs
- linuxPackages_testing.batman_adv
- linuxPackages_testing.bcc
- linuxPackages_testing.can-isotp
- linuxPackages_testing.cpupower
- linuxPackages_testing.cryptodev
- linuxPackages_testing.ddcci-driver
- linuxPackages_testing.digimend
- linuxPackages_testing.dpdk-kmods
- linuxPackages_testing.ena
- linuxPackages_testing.fwts-efi-runtime
- linuxPackages_testing.gcadapter-oc-kmod
- linuxPackages_testing.hid-nintendo
- linuxPackages_testing.hyperv-daemons
- linuxPackages_testing.jool
- linuxPackages_testing.kernel
- linuxPackages_testing.lttng-modules
- linuxPackages_testing.mba6x_bl
- linuxPackages_testing.mbp2018-bridge-drv
- linuxPackages_testing.netatop
- linuxPackages_testing.oci-seccomp-bpf-hook
- linuxPackages_testing.openafs_1_9
- linuxPackages_testing.openrazer
- linuxPackages_testing.perf
- linuxPackages_testing.r8125
- linuxPackages_testing.r8168
- linuxPackages_testing.rtl8812au
- linuxPackages_testing.rtl8821cu
- linuxPackages_testing.rtl88x2bu
- linuxPackages_testing.rtw88 (linuxPackages_testing.rtlwifi_new)
- linuxPackages_testing.rtw89
- linuxPackages_testing.stdenv
- linuxPackages_testing.systemtap
- linuxPackages_testing.tmon
- linuxPackages_testing.usbip
- linuxPackages_testing.v4l2loopback
- linuxPackages_testing.veikk-linux-driver
- linuxPackages_testing.vhba
- linuxPackages_testing.xmm7360-pci
- linuxPackages_testing.xpadneo
- linuxPackages_testing.zfs (linuxPackages_testing.zfsStable ,linuxPackages_testing.zfsUnstable)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
