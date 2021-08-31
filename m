From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dpkt: 1.9.7.1 -> 1.9.7.2
Date: Tue, 31 Aug 2021 13:02:58 +0000
Message-ID: <136253.c909216067@nixpkgs.nixlore.dev>
In-Reply-To: <136253@nixpkgs.nixlore.dev>
References: <136253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136253#issuecomment-909216067
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136253` at 9221a1e8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.angr <https://gist.github.com/29c0907ef6e946769ec6c9ec6ca6a1b2>
- python38Packages.angrop <https://gist.github.com/7cf4fe748806a68ffabd3003be5f7d86>
- python39Packages.angr <https://gist.github.com/ccc9269840c956f7375e25ac6dc4deba>
- python39Packages.angrop <https://gist.github.com/c6fbac8cb4adcbc555ac39a3f9e68228>

  6 packages built successfully:

- john
- python38Packages.dpkt
- python38Packages.pypcap
- python39Packages.dpkt
- python39Packages.pypcap
- visidata

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136253` at 9221a1e8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- john
- python38Packages.angr
- python38Packages.angrop
- python38Packages.dpkt
- python38Packages.pypcap
- python39Packages.angr
- python39Packages.angrop
- python39Packages.dpkt
- python39Packages.pypcap
- visidata
