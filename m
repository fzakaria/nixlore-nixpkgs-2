From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.py-air-control: 2.1.0 -> 2.2.0
Date: Mon, 12 Jul 2021 21:20:04 +0000
Message-ID: <130046.c878604133@nixpkgs.nixlore.dev>
In-Reply-To: <130046@nixpkgs.nixlore.dev>
References: <130046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130046#issuecomment-878604133
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130046` at 0a368cb5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.py-air-control-exporter <https://gist.github.com/de77943aaa00cb9bac3dfe8d0acaf059>
- python39Packages.py-air-control <https://gist.github.com/2229c9d0b7906a9ba03d19b8840709ea>
- python39Packages.py-air-control-exporter <https://gist.github.com/49621cacd234bc09a7b25292bf252179>

  1 package built successfully:

- python38Packages.py-air-control

  1 suggestion:

- warning: unused-argument

Unused argument: `flask`.
Near pkgs/development/python-modules/py-air-control/default.nix:5:3:
```
  |
5 | , flask
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130046` at cc3a070a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.py-air-control-exporter <https://gist.github.com/665e7823bf8f380ee07918c61279b9d4>
- python39Packages.py-air-control <https://gist.github.com/c88e3d7a3e44a6bb42965ddfd4972fa7>
- python39Packages.py-air-control-exporter <https://gist.github.com/2a0fcbbbd21576911893e7997253e47d>

  1 package built successfully:

- python38Packages.py-air-control

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
