From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.flufl_lock: 5.1 -> 6.0
Date: Mon, 13 Sep 2021 08:12:01 +0000
Message-ID: <137620.c917948143@nixpkgs.nixlore.dev>
In-Reply-To: <137620@nixpkgs.nixlore.dev>
References: <137620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137620#issuecomment-917948143
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137620` at 18bd7df3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build:

- mailman <https://gist.github.com/ba74f9a85c9ed1cb99a66c755a8650a8>
- mailman-web <https://gist.github.com/f89255dbc1961d5370f2e4426d2ea903> (python39Packages.mailman-web)
- python38Packages.cartopy <https://gist.github.com/61b8c5c6259e2cc2a2174d14e5b6108d>
- python38Packages.hyperkitty <https://gist.github.com/b814756d0016cab89d6a85fa0afa51da>
- python38Packages.mailman <https://gist.github.com/08a8c1b30dd26ed78cf1e17e98af04c6>
- python38Packages.mailman-hyperkitty <https://gist.github.com/00508a4cf8598107c4e52aaee1e44f9d>
- python38Packages.mailman-web <https://gist.github.com/d0c8553094c47ca8abda1b1d7dfffe64>
- python39Packages.cartopy <https://gist.github.com/e65635d688c5fa5163b4cbf7221b7420>
- python39Packages.hyperkitty <https://gist.github.com/2f73ed58b23d9427c0a19f13f5d04105>
- python39Packages.mailman <https://gist.github.com/ea5d74b3ef47eb385679bb98a8f7006d>
- python39Packages.mailman-hyperkitty <https://gist.github.com/582f20e5c3a2e135ebe42ba2d5365738>

  2 packages built successfully:

- python38Packages.flufl_lock
- python39Packages.flufl_lock

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137620` at 18bd7df3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- mailman <https://gist.github.com/7ad700775184ed8d05cfda4f3a067a61>
- mailman-web <https://gist.github.com/30c9730ff9f20734ae29042858251737> (python39Packages.mailman-web)
- python38Packages.hyperkitty <https://gist.github.com/58a83182fc8623e2f40b5ca421622aa0>
- python38Packages.mailman <https://gist.github.com/aba44da7eb3f3b7cb28ad02b76092c22>
- python38Packages.mailman-hyperkitty <https://gist.github.com/dfe16390c7a805d67bffc84200153e6a>
- python38Packages.mailman-web <https://gist.github.com/a2a00ea54a9f6609c6eb45fc04c15435>
- python39Packages.hyperkitty <https://gist.github.com/a28e22fca1c469f1620781462c724737>
- python39Packages.mailman <https://gist.github.com/beac35f5bdfbf488097311e4348732ca>
- python39Packages.mailman-hyperkitty <https://gist.github.com/4ab0a6de847f0591ee97e1f84e5ed01b>

  4 packages built successfully:

- python38Packages.cartopy
- python38Packages.flufl_lock
- python39Packages.cartopy
- python39Packages.flufl_lock

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
