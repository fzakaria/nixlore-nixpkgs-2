From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.commoncode: 21.8.31 -> 30.0.0
Date: Sat, 25 Sep 2021 06:01:13 +0000
Message-ID: <139381.c927016971@nixpkgs.nixlore.dev>
In-Reply-To: <139381@nixpkgs.nixlore.dev>
References: <139381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139381#issuecomment-927016971
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139381` at dd05ebed run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.extractcode <https://gist.github.com/e80c51387ce70c133739fff4b4f20972>
- python38Packages.scancode-toolkit <https://gist.github.com/05d10c1740f2ef660c50fa54cebae746>
- python39Packages.extractcode <https://gist.github.com/0094c58fe5f7afdb46357c5bb6e56e1c>
- python39Packages.scancode-toolkit <https://gist.github.com/16185cf55ac47c731b9411ffd4b51b0f>

  16 packages built successfully:

- python38Packages.commoncode
- python38Packages.debian-inspector
- python38Packages.extractcode-7z
- python38Packages.extractcode-libarchive
- python38Packages.plugincode
- python38Packages.tern
- python38Packages.typecode
- python38Packages.typecode-libmagic
- python39Packages.commoncode
- python39Packages.debian-inspector
- python39Packages.extractcode-7z
- python39Packages.extractcode-libarchive
- python39Packages.plugincode
- python39Packages.tern
- python39Packages.typecode
- python39Packages.typecode-libmagic

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139381` at dd05ebed run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.extractcode <https://gist.github.com/8faa8eefb12794306012cf80ba8c2d51>
- python38Packages.scancode-toolkit <https://gist.github.com/6aaa7ccbe6ef46649d5617cd36a3d513>
- python39Packages.extractcode <https://gist.github.com/1a2af020767e41e939382fd532db7158>
- python39Packages.scancode-toolkit <https://gist.github.com/2f53d5e81fb83b786d9fdfcf124c9f77>

  16 packages built successfully:

- python38Packages.commoncode
- python38Packages.debian-inspector
- python38Packages.extractcode-7z
- python38Packages.extractcode-libarchive
- python38Packages.plugincode
- python38Packages.tern
- python38Packages.typecode
- python38Packages.typecode-libmagic
- python39Packages.commoncode
- python39Packages.debian-inspector
- python39Packages.extractcode-7z
- python39Packages.extractcode-libarchive
- python39Packages.plugincode
- python39Packages.tern
- python39Packages.typecode
- python39Packages.typecode-libmagic

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
