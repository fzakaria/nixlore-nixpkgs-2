From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.05] linux_5_13: init at 5.13
Date: Tue, 29 Jun 2021 02:26:50 +0000
Message-ID: <128533.c870178272@nixpkgs.nixlore.dev>
In-Reply-To: <128533@nixpkgs.nixlore.dev>
References: <128533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128533#issuecomment-870178272
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128533` at 2b460dcd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- linuxPackages_5_13.anbox <https://gist.github.com/f19bb1c023bf5dec31636223de6adaae>
- linuxPackages_5_13.evdi <https://gist.github.com/21c98146e5e14837865d1dbc794ca551>
- linuxPackages_5_13.lttng-modules <https://gist.github.com/be7e1087c6f57ccbe1d410a202d5514a>
- linuxPackages_5_13.mwprocapture <https://gist.github.com/c8b4572f2cc9e423d42d4104e1be6090>
- linuxPackages_5_13.mxu11x0 <https://gist.github.com/15938f6c31f861cb0c4be0def6272297>
- linuxPackages_5_13.openafs <https://gist.github.com/757fec81cc0f9bf6246b14a8da4d11d3> (linuxPackages_5_13.openafs_1_8)
- linuxPackages_5_13.openafs_1_9 <https://gist.github.com/f39658e571c991c1915f8cf3ebb5d667>
- linuxPackages_5_13.perf <https://gist.github.com/a02a74e5bc2d373e3c37c031ef79f755>
- linuxPackages_5_13.rtl8192eu <https://gist.github.com/aeee0136bdcf196b0efc1c39bad692e0>
- linuxPackages_5_13.rtl8723bs <https://gist.github.com/70fd8725b5522c3ddf1b35e80f22a3f2>
- linuxPackages_5_13.rtl8821ce <https://gist.github.com/93997dc99bf2eca0ae34a9c834f7b6ae>
- linuxPackages_5_13.sch_cake <https://gist.github.com/6ac7bd4d2d8c300fc56fad9c8950299b>
- linuxPackages_5_13.tuxedo-keyboard <https://gist.github.com/ba954af49859b4e1efbfeab6c2e69dc7>

  2 packages skipped due to time constraints:

- linuxPackages_5_13.dpdk
- linuxPackages_5_13.zfsUnstable

  36 packages built successfully:

- linuxPackages_5_13.acpi_call
- linuxPackages_5_13.akvcam
- linuxPackages_5_13.batman_adv
- linuxPackages_5_13.bcc
- linuxPackages_5_13.can-isotp
- linuxPackages_5_13.cpupower
- linuxPackages_5_13.cryptodev
- linuxPackages_5_13.ddcci-driver
- linuxPackages_5_13.digimend
- linuxPackages_5_13.ena
- linuxPackages_5_13.fwts-efi-runtime
- linuxPackages_5_13.gcadapter-oc-kmod
- linuxPackages_5_13.hid-nintendo
- linuxPackages_5_13.hyperv-daemons
- linuxPackages_5_13.jool
- linux_5_13 (linuxPackages_5_13.kernel)
- linuxPackages_5_13.mba6x_bl
- linuxPackages_5_13.mbp2018-bridge-drv
- linuxPackages_5_13.netatop
- linuxPackages_5_13.oci-seccomp-bpf-hook
- linuxPackages_5_13.odp-dpdk
- linuxPackages_5_13.openrazer
- linuxPackages_5_13.r8125
- linuxPackages_5_13.r8168
- linuxPackages_5_13.rtl8812au
- linuxPackages_5_13.rtl8821cu
- linuxPackages_5_13.rtl88x2bu
- linuxPackages_5_13.rtw88 (linuxPackages_5_13.rtlwifi_new)
- linuxPackages_5_13.stdenv
- linuxPackages_5_13.systemtap
- linuxPackages_5_13.tmon
- linuxPackages_5_13.usbip
- linuxPackages_5_13.v4l2loopback
- linuxPackages_5_13.vhba
- linuxPackages_5_13.xpadneo
- linuxPackages_5_13.zfs (linuxPackages_5_13.zfsStable)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
