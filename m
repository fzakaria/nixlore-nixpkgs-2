From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer-daemon,linuxPackages.openrazer: 3.0.1 -> 3.1.0
Date: Mon, 30 Aug 2021 20:22:00 +0000
Message-ID: <136173.c908665443@nixpkgs.nixlore.dev>
In-Reply-To: <136173@nixpkgs.nixlore.dev>
References: <136173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136173#issuecomment-908665443
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136173` at 06ad78ab run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.openrazer
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_testing_bcachefs.openrazer

  4 packages failed to build:

- linuxPackages_4_14.openrazer <https://gist.github.com/58a85da1a6a2d296d89d012dc069f933>
- linuxPackages_4_14_hardened.openrazer <https://gist.github.com/1efa347272f71c2cfc1c16d891ca0860>
- linuxPackages_4_4.openrazer <https://gist.github.com/9c9c022cca3091de525120ff18f4bb39>
- linuxPackages_4_9.openrazer <https://gist.github.com/a52343a8be658f5b6e5cccb0a92a17b6>

  2 packages skipped due to time constraints:

- linuxPackages_latest-libre.openrazer
- linuxPackages_xanmod.openrazer

  14 packages built successfully:

- linuxPackages-libre.openrazer
- linuxPackages.openrazer (linuxPackages_5_10.openrazer)
- linuxPackages_4_19.openrazer
- linuxPackages_4_19_hardened.openrazer
- linuxPackages_hardened.openrazer (linuxPackages_5_10_hardened.openrazer)
- linuxPackages_5_13.openrazer (linuxPackages_latest.openrazer)
- linuxPackages_5_4.openrazer
- linuxPackages_5_4_hardened.openrazer
- linuxPackages_lqx.openrazer
- linuxPackages_zen.openrazer
- openrazer-daemon (python39Packages.openrazer-daemon)
- python38Packages.openrazer
- python38Packages.openrazer-daemon
- python39Packages.openrazer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
