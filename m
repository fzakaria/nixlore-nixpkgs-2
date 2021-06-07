From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] linuxPackages_4_4.v4l2loopback: fix build for 4.4 kernels
Date: Mon, 07 Jun 2021 03:03:44 +0000
Message-ID: <126031.c855541734@nixpkgs.nixlore.dev>
In-Reply-To: <126031@nixpkgs.nixlore.dev>
References: <126031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126031#issuecomment-855541734
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126031` at fe6ece00 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.v4l2loopback
- linuxPackages_hardkernel_latest.v4l2loopback
- linuxPackages_testing_bcachefs.v4l2loopback

  3 packages failed to build:

- linuxPackages_4_4.v4l2loopback <https://gist.github.com/e06265f5d64c0a9e8c2f59e3ff9a64ce>
- linuxPackages_4_9.v4l2loopback <https://gist.github.com/6315991fb5cf0bf820ec54388a18ef8a>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/71f3a7f16f764ca59d74671dc79e5b26>

  1 package skipped due to time constraints:

- linuxPackages-libre.v4l2loopback

  11 packages built successfully:

- linuxPackages.v4l2loopback (linuxPackages_5_10.v4l2loopback)
- linuxPackages_4_14.v4l2loopback
- linuxPackages_4_19.v4l2loopback
- linuxPackages_5_11.v4l2loopback
- linuxPackages_5_12.v4l2loopback (linuxPackages_latest.v4l2loopback)
- linuxPackages_5_4.v4l2loopback
- linuxPackages_hardened.v4l2loopback
- linuxPackages_latest-libre.v4l2loopback
- linuxPackages_latest_hardened.v4l2loopback
- linuxPackages_lqx.v4l2loopback
- linuxPackages_zen.v4l2loopback

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
