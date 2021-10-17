From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Kernels 2021-10-17
Date: Sun, 17 Oct 2021 16:36:52 +0000
Message-ID: <142000.c945155585@nixpkgs.nixlore.dev>
In-Reply-To: <142000@nixpkgs.nixlore.dev>
References: <142000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142000#issuecomment-945155585
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142000` at 8b9b630e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  26 packages failed to build:

- linux_4_14_hardened <https://gist.github.com/33c55b77521690202174f8b95154d002> (linuxPackages_4_14_hardened.kernel)
- linuxKernel.kernels.linux_4_9 <https://gist.github.com/8996c124ece2089c03a119686d01d74a> (linuxKernel.packages.linux_4_9.kernel)
- linux_5_4_hardened <https://gist.github.com/9a7867e5de0b8852bdc6d4e5429ec830> (linuxPackages_5_4_hardened.kernel)
- linuxKernel.packages.linux_4_14.mbp2018-bridge-drv <https://gist.github.com/498362546b414924aa9d3ed930ac6cf8>
- linuxKernel.packages.linux_4_14.mwprocapture <https://gist.github.com/9cbfab8c4707ba6a172a4573f79af59e>
- linuxKernel.packages.linux_4_14.veikk-linux-driver <https://gist.github.com/da46f6c5eb0c92f27af2c505f5b89010>
- linuxPackages_4_14_hardened.mbp2018-bridge-drv <https://gist.github.com/ff61c8a965a35ac6fb58a0d0ebcac7dd> (linuxKernel.packages.linux_4_14_hardened.mbp2018-bridge-drv)
- linuxPackages_4_14_hardened.mwprocapture <https://gist.github.com/9053ce14e41323f366e730a4b3ab3748> (linuxKernel.packages.linux_4_14_hardened.mwprocapture)
- linuxPackages_4_14_hardened.openafs <https://gist.github.com/078acb2a88828a793534157f0439aa08> (linuxKernel.packages.linux_4_14_hardened.openafs ,linuxPackages_4_14_hardened.openafs_1_8)
- linuxPackages_4_14_hardened.openafs_1_9 <https://gist.github.com/06033a71748f84a53333cff82897bd56> (linuxKernel.packages.linux_4_14_hardened.openafs_1_9)
- linuxPackages_4_14_hardened.systemtap <https://gist.github.com/347717412dcf74456403fd43e63965db> (linuxKernel.packages.linux_4_14_hardened.systemtap)
- linuxPackages_4_14_hardened.veikk-linux-driver <https://gist.github.com/98b91f2fc8453af4f9cf924d997d5e04> (linuxKernel.packages.linux_4_14_hardened.veikk-linux-driver)
- linuxPackages_4_14_hardened.xmm7360-pci <https://gist.github.com/e7bbc82dbb4c135a1c4f5055b7cab0d1> (linuxKernel.packages.linux_4_14_hardened.xmm7360-pci)
- linuxKernel.packages.linux_4_9.mbp2018-bridge-drv <https://gist.github.com/1c33ecde3dfbc4f8e45e519bc63231d4>
- linuxKernel.packages.linux_4_9.mwprocapture <https://gist.github.com/f2e5ad9570df7564f7ee601c4d4c5e93>
- linuxKernel.packages.linux_4_9.systemtap <https://gist.github.com/2f216cbb1b4db13bb47ce03649ee89fa>
- linuxKernel.packages.linux_4_9.veikk-linux-driver <https://gist.github.com/33287cdd9362ee6f5723d5216af83ea4>
- linuxKernel.packages.linux_4_9.xmm7360-pci <https://gist.github.com/08d432171309781c8fa75cc08642c1b3>
- linuxPackages_5_4_hardened.mbp2018-bridge-drv <https://gist.github.com/2c0f494cb26b572a9d3aa18fb69bdecb> (linuxKernel.packages.linux_5_4_hardened.mbp2018-bridge-drv)
- linuxPackages_5_4_hardened.mwprocapture <https://gist.github.com/0fcd410f9588651ab63e01614e3c2f0a> (linuxKernel.packages.linux_5_4_hardened.mwprocapture)
- linuxPackages_5_4_hardened.mxu11x0 <https://gist.github.com/6c108d553325ef33efb9b2435a0e7e38> (linuxKernel.packages.linux_5_4_hardened.mxu11x0)
- linuxPackages_5_4_hardened.openafs <https://gist.github.com/3429a52288989c9fc8b84c7b5944f65a> (linuxKernel.packages.linux_5_4_hardened.openafs ,linuxPackages_5_4_hardened.openafs_1_8)
- linuxPackages_5_4_hardened.openafs_1_9 <https://gist.github.com/c55d6d79f122f4f20a3bb324496a78b4> (linuxKernel.packages.linux_5_4_hardened.openafs_1_9)
- linuxPackages_5_4_hardened.systemtap <https://gist.github.com/1e1a296c06cef41b2233589e29e3d0f4> (linuxKernel.packages.linux_5_4_hardened.systemtap)
- linuxPackages_5_4_hardened.veikk-linux-driver <https://gist.github.com/2d130f93f0b2331e0b1d74bbf1d683e3> (linuxKernel.packages.linux_5_4_hardened.veikk-linux-driver)
- linuxPackages_5_4_hardened.xmm7360-pci <https://gist.github.com/c20c5a545ebdd1b24861763216558ad3> (linuxKernel.packages.linux_5_4_hardened.xmm7360-pci)

  695 packages skipped due to time constraints:

- bpftools
- cargo-flamegraph
- crosvm
- cryptodev (linuxKernel.packages.linux_4_9.cryptodev)
- freefall
- gl-gsync-demo
- gnome.gnome-applets
- gpio-utils
- linux (linuxKernel.kernels.linux_5_10 ,linuxKernel.packages.linux_5_10.kernel ,linuxPackages.kernel)
- linux-libre (linuxKernel.kernels.linux_libre ,linuxKernel.packages.linux_libre.kernel ,linuxPackages-libre.kernel)
- ...

  3 packages built successfully:

- linuxKernel.kernels.linux_4_14 (linuxKernel.packages.linux_4_14.kernel)
- linuxKernel.packages.linux_4_14.systemtap
- linuxKernel.packages.linux_4_14.xmm7360-pci

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
