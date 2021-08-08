From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.flufl_lock: 5.0.5 -> 5.1
Date: Sun, 08 Aug 2021 18:12:12 +0000
Message-ID: <133162.c894834592@nixpkgs.nixlore.dev>
In-Reply-To: <133162@nixpkgs.nixlore.dev>
References: <133162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133162#issuecomment-894834592
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133162` at 792abce1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- mailman <https://gist.github.com/cb6569e010f0feab83f581f40ede4f95>
- python38Packages.mailman <https://gist.github.com/5667d4a0438dc08ccab9af9cda36fd36>
- python38Packages.mailman-hyperkitty <https://gist.github.com/5de9594d73f0e9e48318d0d35b5d3a0a>
- python39Packages.mailman <https://gist.github.com/47dbf5729bd59ea44d19b4dad5a40fd5>
- python39Packages.mailman-hyperkitty <https://gist.github.com/f7a4edcbf17d83971d78935d00a7fd3e>

  8 packages built successfully:

- mailman-web (python39Packages.mailman-web)
- python38Packages.cartopy
- python38Packages.flufl_lock
- python38Packages.hyperkitty
- python38Packages.mailman-web
- python39Packages.cartopy
- python39Packages.flufl_lock
- python39Packages.hyperkitty

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133162` at 792abce1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- mailman <https://gist.github.com/075a284c7365f24171eda11d2c822012>
- python38Packages.mailman <https://gist.github.com/7b730040fbce6577656aeeba0cc3fb74>
- python38Packages.mailman-hyperkitty <https://gist.github.com/9cbb8c9ad447f23cca9870058fd46a05>
- python39Packages.cartopy <https://gist.github.com/c67ba07025a413f182ce829cd8dd9719>
- python39Packages.mailman <https://gist.github.com/09942339d21b2b5ea609a8828763ee6f>
- python39Packages.mailman-hyperkitty <https://gist.github.com/1ef7e776788cfc219b3b73a51e75df78>

  1 package skipped due to time constraints:

- python38Packages.cartopy

  6 packages built successfully:

- mailman-web (python39Packages.mailman-web)
- python38Packages.flufl_lock
- python38Packages.hyperkitty
- python38Packages.mailman-web
- python39Packages.flufl_lock
- python39Packages.hyperkitty

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
