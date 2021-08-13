From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.cma: 3.0.3 -> 3.1.0
Date: Fri, 13 Aug 2021 21:33:31 +0000
Message-ID: <133798.c898731182@nixpkgs.nixlore.dev>
In-Reply-To: <133798@nixpkgs.nixlore.dev>
References: <133798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133798#issuecomment-898731182
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133798` at 847842d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.optuna <https://gist.github.com/edc538edafb6f47013fd1728bf85807e>
- python39Packages.optuna <https://gist.github.com/2c3818daacb197acd3519fab610339f0>

  2 packages built successfully:

- python38Packages.cma
- python39Packages.cma

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133798` at 847842d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.cma <https://gist.github.com/07df2b685f95a5167ad3900ea2b7c81c>
- python38Packages.optuna <https://gist.github.com/1df0df54af613ffcbed30c2b4e0c0bcf>
- python39Packages.cma <https://gist.github.com/85da5c1ea9b592b221634932af15ec89>
- python39Packages.optuna <https://gist.github.com/47fc6c68fae78f00f431682773dd64e0>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
