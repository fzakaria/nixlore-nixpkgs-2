From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Kernels 2021-09-26
Date: Sun, 26 Sep 2021 19:07:06 +0000
Message-ID: <139551.c927354775@nixpkgs.nixlore.dev>
In-Reply-To: <139551@nixpkgs.nixlore.dev>
References: <139551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139551#issuecomment-927354775
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139551` at bb21f231 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  32 packages failed to build:

- linux_4_14_hardened <https://gist.github.com/8e8e8b1c338900c89af45253fba9693e> (linuxPackages_4_14_hardened.kernel)
- linuxKernel.kernels.linux_4_4 <https://gist.github.com/44b6aedaf665e9aa2b47fc3f4ca39010> (linuxKernel.packages.linux_4_4.kernel)
- linuxKernel.kernels.linux_4_9 <https://gist.github.com/e34c9f0865827735ac77491feb5a02d8> (linuxKernel.packages.linux_4_9.kernel)
- linux_5_14_hardened <https://gist.github.com/804ef9cd926ecac28ff152a23338531d> (linuxPackages_5_14_hardened.kernel)
- linuxKernel.packages.linux_4_14.mbp2018-bridge-drv <https://gist.github.com/494ae48efe0c656ccba97087ee4e8e23>
- linuxKernel.packages.linux_4_14.mwprocapture <https://gist.github.com/b24af7e7a6ae1d5023efbd609042c33a>
- linuxKernel.packages.linux_4_14.veikk-linux-driver <https://gist.github.com/7a4b6846d8a8785a44e73d282462a601>
- linuxPackages_4_14_hardened.mbp2018-bridge-drv <https://gist.github.com/d71171f10471e38e82e1733e46662fc0> (linuxKernel.packages.linux_4_14_hardened.mbp2018-bridge-drv)
- linuxPackages_4_14_hardened.mwprocapture <https://gist.github.com/f74f3a12b1af89e7064c46e2aa6eab7f> (linuxKernel.packages.linux_4_14_hardened.mwprocapture)
- linuxPackages_4_14_hardened.openafs <https://gist.github.com/e5a4e731c5992e2d817ae17033aa8751> (linuxKernel.packages.linux_4_14_hardened.openafs ,linuxPackages_4_14_hardened.openafs_1_8)
- linuxPackages_4_14_hardened.openafs_1_9 <https://gist.github.com/e98f9c9ead40ec4b47bcc02a13c5e4c2> (linuxKernel.packages.linux_4_14_hardened.openafs_1_9)
- linuxPackages_4_14_hardened.systemtap <https://gist.github.com/c9d6642b3909e8560143175af35db551> (linuxKernel.packages.linux_4_14_hardened.systemtap)
- linuxPackages_4_14_hardened.veikk-linux-driver <https://gist.github.com/fc6a334e3e4b2e12fa0ed848ff98b882> (linuxKernel.packages.linux_4_14_hardened.veikk-linux-driver)
- linuxPackages_4_14_hardened.xmm7360-pci <https://gist.github.com/7a042d7200dcb915b18cd6e4bfa2beac> (linuxKernel.packages.linux_4_14_hardened.xmm7360-pci)
- linuxKernel.packages.linux_4_4.mbp2018-bridge-drv <https://gist.github.com/4624c7f889d27cc0d715a9299afe70a8>
- linuxKernel.packages.linux_4_4.mwprocapture <https://gist.github.com/b3423859c76b70f3c2dc5cbb845db47b>
- linuxKernel.packages.linux_4_4.systemtap <https://gist.github.com/317b40db149640b7c522b92aa136296f>
- linuxKernel.packages.linux_4_4.veikk-linux-driver <https://gist.github.com/c7a64967cd311025895c77a035dcad4c>
- linuxKernel.packages.linux_4_4.xmm7360-pci <https://gist.github.com/494af1bd7d7272e75467410bf215eacd>
- linuxKernel.packages.linux_4_9.mbp2018-bridge-drv <https://gist.github.com/bd3f5fd634068f9b2520c4486203d372>
- linuxKernel.packages.linux_4_9.mwprocapture <https://gist.github.com/71ed82de868807722b4e41bb3b35879b>
- linuxKernel.packages.linux_4_9.systemtap <https://gist.github.com/91f3b94c553bc6714af308971d7de55d>
- linuxKernel.packages.linux_4_9.veikk-linux-driver <https://gist.github.com/bdf683c321e38a9e202aa12bef978374>
- linuxKernel.packages.linux_4_9.xmm7360-pci <https://gist.github.com/5d3234abca74876b4e7c6ba735a0934b>
- linuxPackages_5_14_hardened.mbp2018-bridge-drv <https://gist.github.com/1a2cb89f27445c9bae2a2f62d2e158ab> (linuxKernel.packages.linux_5_14_hardened.mbp2018-bridge-drv)
- linuxPackages_5_14_hardened.mwprocapture <https://gist.github.com/42128dfdd142bf080b7e03694728399e> (linuxKernel.packages.linux_5_14_hardened.mwprocapture)
- linuxPackages_5_14_hardened.mxu11x0 <https://gist.github.com/f6e8cccc78a0f24c1ebf2a566368ae42> (linuxKernel.packages.linux_5_14_hardened.mxu11x0)
- linuxPackages_5_14_hardened.openafs <https://gist.github.com/c540c394b878b5de0771dcc433c23278> (linuxKernel.packages.linux_5_14_hardened.openafs ,linuxPackages_5_14_hardened.openafs_1_8)
- linuxPackages_5_14_hardened.openafs_1_9 <https://gist.github.com/018116fe834628ffb48d4c3650eae372> (linuxKernel.packages.linux_5_14_hardened.openafs_1_9)
- linuxPackages_5_14_hardened.systemtap <https://gist.github.com/57103f387160087b385d36d5a897bcae> (linuxKernel.packages.linux_5_14_hardened.systemtap)
- linuxPackages_5_14_hardened.veikk-linux-driver <https://gist.github.com/06098e6c816d10dd79a17434250c571f> (linuxKernel.packages.linux_5_14_hardened.veikk-linux-driver)
- linuxPackages_5_14_hardened.xmm7360-pci <https://gist.github.com/00b9a5483c512817204a0750f9502f56> (linuxKernel.packages.linux_5_14_hardened.xmm7360-pci)

  686 packages skipped due to time constraints:

- bpftools
- cargo-flamegraph
- crosvm
- cryptodev (linuxKernel.packages.linux_4_9.cryptodev)
- freefall
- gnome.gnome-applets
- gpio-utils
- linux (linuxKernel.kernels.linux_5_10 ,linuxKernel.packages.linux_5_10.kernel ,linuxPackages.kernel)
- linux-libre (linuxKernel.kernels.linux_libre ,linuxKernel.packages.linux_libre.kernel ,linuxPackages-libre.kernel)
- linuxKernel.kernels.linux_4_19 (linuxKernel.packages.linux_4_19.kernel)
- ...

  3 packages built successfully:

- linuxKernel.kernels.linux_4_14 (linuxKernel.packages.linux_4_14.kernel)
- linuxKernel.packages.linux_4_14.systemtap
- linuxKernel.packages.linux_4_14.xmm7360-pci

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
