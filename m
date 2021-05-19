From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821cu: switch to a more maintained fork
Date: Wed, 19 May 2021 07:36:30 +0000
Message-ID: <123636.c843832126@nixpkgs.nixlore.dev>
In-Reply-To: <123636@nixpkgs.nixlore.dev>
References: <123636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123636#issuecomment-843832126
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123636` at e27ab84f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxPackages-libre.rtl8821cu
- linuxPackages_4_4.rtl8821cu
- linuxPackages_4_9.rtl8821cu
- linuxPackages_hardkernel_4_14.rtl8821cu
- linuxPackages_hardkernel_latest.rtl8821cu
- linuxPackages_latest-libre.rtl8821cu
- linuxPackages_testing_bcachefs.rtl8821cu
- linuxPackages_xanmod.rtl8821cu

  10 packages failed to build:

- linuxPackages.rtl8821cu <https://gist.github.com/ba2a97cb3a64b7e1c98bc3d96c12c9a2> (linuxPackages_5_10.rtl8821cu)
- linuxPackages_4_14.rtl8821cu <https://gist.github.com/c30ee4ee4e12d1cd3f2aaa49538af87a>
- linuxPackages_4_19.rtl8821cu <https://gist.github.com/65a95e98bcc04073a9bc23e5a51c32ad>
- linuxPackages_5_11.rtl8821cu <https://gist.github.com/649a01d16eada01f47c1f932341bd6b4> (linuxPackages_latest.rtl8821cu)
- linuxPackages_5_12.rtl8821cu <https://gist.github.com/d0492c38051b40bb4a929f9a10645c65>
- linuxPackages_5_4.rtl8821cu <https://gist.github.com/46f7d957fc1f24bf930746187592bf81>
- linuxPackages_hardened.rtl8821cu <https://gist.github.com/0cf9a21c3083342ac960348286898e06>
- linuxPackages_latest_hardened.rtl8821cu <https://gist.github.com/97587b8f0b57c5a4a1834ec3d1692fc8>
- linuxPackages_lqx.rtl8821cu <https://gist.github.com/c099cc21fb78632e5e72717006ff712c>
- linuxPackages_zen.rtl8821cu <https://gist.github.com/999bd5db9a1e0d074d3b79298dc46151>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123636` at e27ab84f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.rtl8821cu
- linuxPackages_hardkernel_4_14.rtl8821cu
- linuxPackages_hardkernel_latest.rtl8821cu
- linuxPackages_latest-libre.rtl8821cu

  1 package skipped due to time constraints:

- tests.trivial

  14 packages built successfully:

- linuxPackages.rtl8821cu (linuxPackages_5_10.rtl8821cu)
- linuxPackages_4_14.rtl8821cu
- linuxPackages_4_19.rtl8821cu
- linuxPackages_4_4.rtl8821cu
- linuxPackages_4_9.rtl8821cu
- linuxPackages_5_11.rtl8821cu (linuxPackages_latest.rtl8821cu)
- linuxPackages_5_12.rtl8821cu
- linuxPackages_5_4.rtl8821cu
- linuxPackages_hardened.rtl8821cu
- linuxPackages_latest_hardened.rtl8821cu
- linuxPackages_lqx.rtl8821cu
- linuxPackages_testing_bcachefs.rtl8821cu
- linuxPackages_xanmod.rtl8821cu
- linuxPackages_zen.rtl8821cu
