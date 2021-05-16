From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx: 5.11.20 -> 5.11.21
Date: Sun, 16 May 2021 14:21:06 +0000
Message-ID: <123234.c841824214@nixpkgs.nixlore.dev>
In-Reply-To: <123234@nixpkgs.nixlore.dev>
References: <123234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123234#issuecomment-841824214
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123234` at 1e6a687f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- linuxPackages_lqx.anbox
- linuxPackages_lqx.evdi
- linuxPackages_lqx.lttng-modules
- linuxPackages_lqx.r8125
- linuxPackages_lqx.rtl8192eu
- linuxPackages_lqx.rtl8723bs
- linuxPackages_lqx.sch_cake

  6 packages failed to build:

- linuxPackages_lqx.ena <https://gist.github.com/c22f67707f76946171964ba51ff9db44>
- linuxPackages_lqx.mwprocapture <https://gist.github.com/f3daf78acf473c109eff6bc2e3b83b4b>
- linuxPackages_lqx.mxu11x0 <https://gist.github.com/8398e16a69221f7a2598e1f7f0b8c593>
- linuxPackages_lqx.rtl8821ce <https://gist.github.com/38500bf443e15034437c9c0287f26587>
- linuxPackages_lqx.rtl8821cu <https://gist.github.com/d73e1e48ae18f019df8785e91cd8c4e2>
- linuxPackages_lqx.tuxedo-keyboard <https://gist.github.com/57234baa220f28f3670fd86e30868ede>

  2 packages skipped due to time constraints:

- linuxPackages_lqx.dpdk
- linuxPackages_lqx.openafs_1_9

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
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable)
- linuxPackages_lqx.zfsUnstable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
