From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx: 5.11.19 -> 5.11.20
Date: Wed, 12 May 2021 20:39:59 +0000
Message-ID: <122748.c840081964@nixpkgs.nixlore.dev>
In-Reply-To: <122748@nixpkgs.nixlore.dev>
References: <122748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122748#issuecomment-840081964
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122748` at 5c4c71c3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxPackages_lqx.evdi
- linuxPackages_lqx.lttng-modules
- linuxPackages_lqx.r8125
- linuxPackages_lqx.rtl8723bs
- linuxPackages_lqx.sch_cake

  8 packages failed to build:

- linuxPackages_lqx.anbox <https://gist.github.com/dd40e25660fa2f24cdc44af82280589c>
- linuxPackages_lqx.ena <https://gist.github.com/e0d9c092be9858978433874ce375f5fc>
- linuxPackages_lqx.mwprocapture <https://gist.github.com/6cdec7c02268763677e8a1ab1509051b>
- linuxPackages_lqx.mxu11x0 <https://gist.github.com/74cc18caaf0b09b3588c4b3436135be2>
- linuxPackages_lqx.rtl8192eu <https://gist.github.com/e1fdb8e40252f5d9e33e14760d93b021>
- linuxPackages_lqx.rtl8821ce <https://gist.github.com/5b796b4600fb21f649c3a130fb417d35>
- linuxPackages_lqx.rtl8821cu <https://gist.github.com/e8db223d39c2f14c506ff2dc8f444034>
- linuxPackages_lqx.tuxedo-keyboard <https://gist.github.com/d5047e4620497e00d79448a81ed1f51b>

  2 packages skipped due to time constraints:

- linuxPackages_lqx.dpdk
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable)

  33 packages built successfully:

- linuxPackages_lqx.acpi_call
- linuxPackages_lqx.akvcam
- linuxPackages_lqx.batman_adv
- linuxPackages_lqx.bcc
- linuxPackages_lqx.can-isotp
- linuxPackages_lqx.cpupower
- linuxPackages_lqx.cryptodev
- linuxPackages_lqx.ddcci-driver
- linuxPackages_lqx.digimend
- linuxPackages_lqx.fwts-efi-runtime
- linuxPackages_lqx.gcadapter-oc-kmod
- linuxPackages_lqx.hyperv-daemons
- linuxPackages_lqx.jool
- linux_lqx (linuxPackages_lqx.kernel)
- linuxPackages_lqx.mba6x_bl
- linuxPackages_lqx.mbp2018-bridge-drv
- linuxPackages_lqx.netatop
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_lqx.openafs (linuxPackages_lqx.openafs_1_8)
- linuxPackages_lqx.openafs_1_9
- linuxPackages_lqx.openrazer
- linuxPackages_lqx.perf
- linuxPackages_lqx.r8168
- linuxPackages_lqx.rtl8812au
- linuxPackages_lqx.rtl88x2bu
- linuxPackages_lqx.rtw88 (linuxPackages_lqx.rtlwifi_new)
- linuxPackages_lqx.systemtap
- linuxPackages_lqx.tmon
- linuxPackages_lqx.usbip
- linuxPackages_lqx.v4l2loopback
- linuxPackages_lqx.vhba
- linuxPackages_lqx.xpadneo
- linuxPackages_lqx.zfsUnstable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
