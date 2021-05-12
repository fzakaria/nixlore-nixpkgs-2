From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flufl_lock: fix darwin build
Date: Wed, 12 May 2021 08:40:31 +0000
Message-ID: <122689.c839585412@nixpkgs.nixlore.dev>
In-Reply-To: <122689@nixpkgs.nixlore.dev>
References: <122689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122689#issuecomment-839585412
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122689` at 90075dd1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.cartopy <https://gist.github.com/2900837fd9fb2d6da9d1eedb8a2e1d49>
- python39Packages.cartopy <https://gist.github.com/bb0d2c5f4caba9d7d858fce71beeba2a>

  11 packages built successfully:

- mailman
- mailman-web (python38Packages.mailman-web)
- python38Packages.flufl_lock
- python38Packages.hyperkitty
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python39Packages.flufl_lock
- python39Packages.hyperkitty
- python39Packages.mailman
- python39Packages.mailman-hyperkitty
- python39Packages.mailman-web

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122689` at 90075dd1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built successfully:

- mailman
- mailman-web (python38Packages.mailman-web)
- python38Packages.cartopy
- python38Packages.flufl_lock
- python38Packages.hyperkitty
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python39Packages.cartopy
- python39Packages.flufl_lock
- python39Packages.hyperkitty
- python39Packages.mailman
- python39Packages.mailman-hyperkitty
- python39Packages.mailman-web
