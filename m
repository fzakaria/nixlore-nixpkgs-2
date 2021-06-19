From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.12.11 -> 5.12.12
Date: Sat, 19 Jun 2021 11:22:06 +0000
Message-ID: <127434.c864392993@nixpkgs.nixlore.dev>
In-Reply-To: <127434@nixpkgs.nixlore.dev>
References: <127434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127434#issuecomment-864392993
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127434` at efa67f2c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  45 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/f6212bc496e8481fd75eccc5d25b320a>
- linuxPackages_xanmod.akvcam <https://gist.github.com/485b7a26d736772d209abebe34892489>
- linuxPackages_xanmod.anbox <https://gist.github.com/0792a01ed6cb2a4fd2ec8e8468f38ff6>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/6d64be07d60598bf97d86a2166ea12af>
- linuxPackages_xanmod.bcc <https://gist.github.com/7b01a6c446eb45501ce41f573c4afa22>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/351f439a64d12c7b090d30a235757d88>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/a5fabc45d9da5dba629933d53d71b2f4>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/fba0d72323577364931bfb45c503a2e7>
- linuxPackages_xanmod.digimend <https://gist.github.com/bffe02a91b5cf97eff6de98f5e5eb60d>
- linuxPackages_xanmod.ena <https://gist.github.com/d114ec0ba50f3c972ebba360a5b28da0>
- linuxPackages_xanmod.evdi <https://gist.github.com/64d6f40ac517a065f4531195f86eb751>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/de24921d99969e28f04cf9b58259554b>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/cd57a16cc2550e4deb3c3b8b9ba553d4>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/a455283950aed91f901d15ef348d1249>
- linuxPackages_xanmod.jool <https://gist.github.com/d5ae0e274f1c2afa51a7577c44b94547>
- linux_xanmod <https://gist.github.com/ff97542830ef7f7a6e936c6bd3c3e1e5> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/905f442dda715d04b9866c1e0c53b729>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/786ec35cf44fc7ec7c89942f27009920>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/a5a7c2d2c090b51b2dd6179cc7bfd223>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/d3915c2673babdbe3bde746cecad6c53>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/6459c8c45b56a325fe86d00372c1d65c>
- linuxPackages_xanmod.netatop <https://gist.github.com/7787daea4e468a93da7ccaea858ad152>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/8bbbaf6a9f91b8ca87b2c0fa1d09a45d>
- linuxPackages_xanmod.openafs <https://gist.github.com/1441839c65f115361da2d47fc2ce8c72> (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/f92226dcef2d4c1896a394f50075f5d6>
- linuxPackages_xanmod.openrazer <https://gist.github.com/fb20f2cb3761dc06183f4592a1026518>
- linuxPackages_xanmod.perf <https://gist.github.com/b172b75b7330241a0d5a8aa4d41dc870>
- linuxPackages_xanmod.r8125 <https://gist.github.com/0252e0e42c027ac016b1b1acae1dc7b8>
- linuxPackages_xanmod.r8168 <https://gist.github.com/ba5b2afb9a0f90e9a2e99c7149f2b92e>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/38e3530b23bafc019a32114b283f4e74>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/a6a263fa681465e3f486f623d4fcb34e>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/05264d71c8f3ea7bbb60e5d9123d267d>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/6381963245d7c193d05206e02c029b58>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/a3c503b07112396b1bda6299d7db8216>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/da7f1cffbf860668016d72e2e9ad1c0d>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/e4c6f4183ccedb6f10a4720d7db7cd14> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/9d315260957074981464c20ee9c0af94>
- linuxPackages_xanmod.systemtap <https://gist.github.com/82a23c8de37e8d29c5b2c06c704d3788>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/63fcbb5bb9dc35716149e979e04ad50f>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/787dfee897cbb2633aaebf25abc73d97>
- linuxPackages_xanmod.veikk-linux-driver <https://gist.github.com/60407dbb81d639c0c4c172d2ffb39b9d>
- linuxPackages_xanmod.vhba <https://gist.github.com/1a239316a977f25668732d463bc3792f>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/c1bb30358da8e3866794c3bf6603c9b2>
- linuxPackages_xanmod.zfs <https://gist.github.com/34e482066d203ce96c3015eb2bc09d48> (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable <https://gist.github.com/05e15abf5a3fb2d46dfcef89763d1d99>

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
