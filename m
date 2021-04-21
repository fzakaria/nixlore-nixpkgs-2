From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isgx: fix support for 5.11
Date: Wed, 21 Apr 2021 09:41:19 +0000
Message-ID: <120041.c823927909@nixpkgs.nixlore.dev>
In-Reply-To: <120041@nixpkgs.nixlore.dev>
References: <120041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120041#issuecomment-823927909
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120041` at 7745b7a9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages-libre.isgx
- linuxPackages_hardkernel_4_14.isgx
- linuxPackages_hardkernel_latest.isgx
- linuxPackages_latest-libre.isgx
- linuxPackages_testing_bcachefs.isgx
- linuxPackages_xanmod.isgx

  11 packages failed to build:

- linuxPackages.isgx <https://gist.github.com/4bdac9ff440f44f6402aea71e3ebdbbe> (linuxPackages_5_10.isgx ,linuxPackages_xen_dom0.isgx)
- linuxPackages_4_14.isgx <https://gist.github.com/64fe94914af701f0a84afc298f339970>
- linuxPackages_4_19.isgx <https://gist.github.com/1f446d425667cd7da5a879f7fe033e90>
- linuxPackages_4_4.isgx <https://gist.github.com/3502639eece0c3d5a67d028948f82a82>
- linuxPackages_4_9.isgx <https://gist.github.com/ee847b237b1aaf80b1af564f9d6b3ecb>
- linuxPackages_5_11.isgx <https://gist.github.com/5d7d5198a472692cc38117468b6b30ba> (linuxPackages_latest.isgx ,linuxPackages_latest_xen_dom0.isgx)
- linuxPackages_5_4.isgx <https://gist.github.com/dda03b7e3334f8590848bffaa3554a69>
- linuxPackages_hardened.isgx <https://gist.github.com/6a39d37014c5ba19984934d7e0bf199a> (linuxPackages_xen_dom0_hardened.isgx)
- linuxPackages_latest_hardened.isgx <https://gist.github.com/9770f8f2c88957ce8226baaf89fd6edd> (linuxPackages_latest_xen_dom0_hardened.isgx)
- linuxPackages_lqx.isgx <https://gist.github.com/cfd8d97cbc7fd770dd69969036bf1009>
- linuxPackages_zen.isgx <https://gist.github.com/98c79f289036980bf746efd118f2e090>

  1 suggestion:

- warning: unused-argument

Unused argument: `kernelAtLeast`.
Near pkgs/os-specific/linux/isgx/default.nix:1:53:
```
  |
1 | { stdenv, lib, fetchFromGitHub, fetchpatch, kernel, kernelAtLeast }:
  |                                                     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120041` at 7745b7a9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.isgx
- linuxPackages_hardkernel_4_14.isgx
- linuxPackages_hardkernel_latest.isgx
- linuxPackages_latest-libre.isgx

  17 packages built successfully:

- linuxPackages.isgx (linuxPackages_5_10.isgx)
- linuxPackages_4_14.isgx
- linuxPackages_4_19.isgx
- linuxPackages_4_4.isgx
- linuxPackages_4_9.isgx
- linuxPackages_5_11.isgx (linuxPackages_latest.isgx)
- linuxPackages_5_4.isgx
- linuxPackages_hardened.isgx
- linuxPackages_latest_hardened.isgx
- linuxPackages_latest_xen_dom0.isgx
- linuxPackages_latest_xen_dom0_hardened.isgx
- linuxPackages_lqx.isgx
- linuxPackages_testing_bcachefs.isgx
- linuxPackages_xanmod.isgx
- linuxPackages_xen_dom0.isgx
- linuxPackages_xen_dom0_hardened.isgx
- linuxPackages_zen.isgx

  1 suggestion:

- warning: unused-argument

Unused argument: `kernelAtLeast`.
Near pkgs/os-specific/linux/isgx/default.nix:1:53:
```
  |
1 | { stdenv, lib, fetchFromGitHub, fetchpatch, kernel, kernelAtLeast }:
  |                                                     ^
```
