From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.13.12-zen1 -> 5.13.13-zen1
Date: Fri, 27 Aug 2021 07:01:00 +0000
Message-ID: <135820.c906974215@nixpkgs.nixlore.dev>
In-Reply-To: <135820@nixpkgs.nixlore.dev>
References: <135820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135820#issuecomment-906974215
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135820` at 093349c1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- linuxPackages_zen.anbox <https://gist.github.com/444db316952a27810d98a80594438e14>
- linuxPackages_zen.evdi <https://gist.github.com/ecf12c28094b1555f35b118e7932ce87>
- linuxPackages_zen.mwprocapture <https://gist.github.com/44a09549fd2f7e485b7c5e823fe2eaf1>
- linuxPackages_zen.mxu11x0 <https://gist.github.com/9d6d9cb0e8e5406423debcab77685e2d>
- linuxPackages_zen.rtl8192eu <https://gist.github.com/55d713ecbdd54dcbd1aac16863349ef4>
- linuxPackages_zen.rtl8723bs <https://gist.github.com/9edeef2e7e2a372407330f4aa272b1cc>
- linuxPackages_zen.rtl8821ce <https://gist.github.com/a0d57599ccc754a905212ad077d8e6fa>
- linuxPackages_zen.sch_cake <https://gist.github.com/4dcdc8f2e11c1bf53ec100b96eb3da70>
- linuxPackages_zen.tuxedo-keyboard <https://gist.github.com/b124122804bb70adec37dee28cb52edd>

  3 packages skipped due to time constraints:

- linuxPackages_zen.dpdk-kmods
- linuxPackages_zen.openafs (linuxPackages_zen.openafs_1_8)
- linuxPackages_zen.openafs_1_9

  40 packages built successfully:

- linuxPackages_zen.acpi_call
- linuxPackages_zen.akvcam
- linuxPackages_zen.apfs
- linuxPackages_zen.batman_adv
- linuxPackages_zen.bcc
- linuxPackages_zen.can-isotp
- linuxPackages_zen.cpupower
- linuxPackages_zen.cryptodev
- linuxPackages_zen.ddcci-driver
- linuxPackages_zen.digimend
- linuxPackages_zen.ena
- linuxPackages_zen.fwts-efi-runtime
- linuxPackages_zen.gcadapter-oc-kmod
- linuxPackages_zen.hid-nintendo
- linuxPackages_zen.hyperv-daemons
- linuxPackages_zen.jool
- linux_zen (linuxPackages_zen.kernel)
- linuxPackages_zen.lttng-modules
- linuxPackages_zen.mba6x_bl
- linuxPackages_zen.mbp2018-bridge-drv
- linuxPackages_zen.netatop
- linuxPackages_zen.oci-seccomp-bpf-hook
- linuxPackages_zen.openrazer
- linuxPackages_zen.perf
- linuxPackages_zen.r8125
- linuxPackages_zen.r8168
- linuxPackages_zen.rtl8812au
- linuxPackages_zen.rtl8821cu
- linuxPackages_zen.rtl88x2bu
- linuxPackages_zen.rtw88 (linuxPackages_zen.rtlwifi_new)
- linuxPackages_zen.rtw89
- linuxPackages_zen.systemtap
- linuxPackages_zen.tmon
- linuxPackages_zen.usbip
- linuxPackages_zen.v4l2loopback
- linuxPackages_zen.veikk-linux-driver
- linuxPackages_zen.vhba
- linuxPackages_zen.xmm7360-pci
- linuxPackages_zen.xpadneo
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
