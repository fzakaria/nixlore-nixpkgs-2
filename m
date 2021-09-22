From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.sigtools: 2.0.2 -> 2.0.3
Date: Wed, 22 Sep 2021 23:39:44 +0000
Message-ID: <139029.c925404323@nixpkgs.nixlore.dev>
In-Reply-To: <139029@nixpkgs.nixlore.dev>
References: <139029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139029#issuecomment-925404323
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139029` at 09335a4e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- zerobin <https://gist.github.com/d2d2eea9125c4aaa560b162d491d3c86>

  4 packages built successfully:

- python38Packages.clize
- python38Packages.sigtools
- python39Packages.clize
- python39Packages.sigtools

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sigtools/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139029` at 09335a4e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- zerobin <https://gist.github.com/b877ad33f87bb100e69dc7314c0266e0>

  4 packages built successfully:

- python38Packages.clize
- python38Packages.sigtools
- python39Packages.clize
- python39Packages.sigtools

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sigtools/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
