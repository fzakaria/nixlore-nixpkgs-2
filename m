From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] patchutils: add 0.4.2 variant + remove meta.executable + enable tests + fix inter-dependencies by wrapping
Date: Wed, 13 Oct 2021 22:14:58 +0000
Message-ID: <141567.c942760798@nixpkgs.nixlore.dev>
In-Reply-To: <141567@nixpkgs.nixlore.dev>
References: <141567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141567#issuecomment-942760798
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141567` at a55acc92 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- patchutils
- patchutils_0_3_3
- patchutils_0_4_2
- pokerth
- pokerth-server
- python38Packages.ydiff
- ydiff (python39Packages.ydiff)

--------

Result of `nixpkgs-review pr 141567` at a55acc92 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.tbs
- linuxPackages_hardkernel_latest.tbs

  17 packages failed to build:

- linuxKernel.packages.linux_4_14.tbs <https://gist.github.com/f048839a844c7dc7152a1ef95d0fa1e5>
- linuxPackages_4_14_hardened.tbs <https://gist.github.com/ac601c81a71972dd3a566bbfa80d781f> (linuxKernel.packages.linux_4_14_hardened.tbs)
- linuxKernel.packages.linux_4_19.tbs <https://gist.github.com/91eaf38acba2a1b0185f531c8f2fb4bf>
- linuxPackages_4_19_hardened.tbs <https://gist.github.com/2757d53d5d51beb8bbdfd8b614a2e175> (linuxKernel.packages.linux_4_19_hardened.tbs)
- linuxKernel.packages.linux_4_4.tbs <https://gist.github.com/731a748bf1a52c658566a41ee5cd150a>
- linuxKernel.packages.linux_4_9.tbs <https://gist.github.com/99e4d5c3b0e4de5db9b8451cb7e528b6>
- linuxPackages.tbs <https://gist.github.com/29ce600ebb32dd3bcedcd61046f70046> (linuxKernel.packages.linux_5_10.tbs)
- linuxPackages_hardened.tbs <https://gist.github.com/83c8ea12a21a46a3eb1f33fac28c6f38> (linuxPackages_5_10_hardened.tbs)
- linuxPackages_latest.tbs <https://gist.github.com/879a0d06732a6a654f42f2bee9648c52> (linuxKernel.packages.linux_5_14.tbs)
- linuxPackages_5_14_hardened.tbs <https://gist.github.com/320a6c6f54851b92ada16367714592bb> (linuxKernel.packages.linux_5_14_hardened.tbs)
- linuxKernel.packages.linux_5_4.tbs <https://gist.github.com/f1b651e4fd6df324a7663d807d868201>
- linuxPackages_5_4_hardened.tbs <https://gist.github.com/1d2d5f06c9af189c570df91f0eb3793f> (linuxKernel.packages.linux_5_4_hardened.tbs)
- linuxPackages-libre.tbs <https://gist.github.com/43726cc09f3c7532adbc0565446945f8> (linuxKernel.packages.linux_libre.tbs)
- linuxPackages_lqx.tbs <https://gist.github.com/a7d7c1cb08f519ef73d403475faebf26> (linuxKernel.packages.linux_lqx.tbs)
- linuxPackages_testing_bcachefs.tbs <https://gist.github.com/ed5b3e05e65cf89da3468afb98b23307> (linuxKernel.packages.linux_testing_bcachefs.tbs)
- linuxPackages_xanmod.tbs <https://gist.github.com/ae663acb09b568f718effa841205a4e4> (linuxKernel.packages.linux_xanmod.tbs)
- linuxPackages_zen.tbs <https://gist.github.com/e9cbe98563422d3d839b3c32295fc910> (linuxKernel.packages.linux_zen.tbs)

  1 package skipped due to time constraints:

- linuxPackages_latest-libre.tbs (linuxKernel.packages.linux_latest_libre.tbs)

  7 packages built successfully:

- patchutils
- patchutils_0_3_3
- patchutils_0_4_2
- pokerth
- pokerth-server
- python38Packages.ydiff
- ydiff (python39Packages.ydiff)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
