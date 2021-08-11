From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-filter-subpackage: move pytestCheckHook to checkInputs
Date: Wed, 11 Aug 2021 19:30:39 +0000
Message-ID: <133497.c897093799@nixpkgs.nixlore.dev>
In-Reply-To: <133497@nixpkgs.nixlore.dev>
References: <133497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133497#issuecomment-897093799
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133497` at df31d830 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built successfully:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-filter-subpackage
- python38Packages.reproject
- python38Packages.spectral-cube
- python38Packages.sunpy
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-filter-subpackage
- python39Packages.reproject
- python39Packages.spectral-cube
- python39Packages.sunpy

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pytest-filter-subpackage/default.nix:38:3:
```
   |
38 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 133497` at df31d830 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.sunpy <https://gist.github.com/c119178ddf08d351eb940fc89b3e8aa8>
- python39Packages.sunpy <https://gist.github.com/07f3b417e45e527f4f7af692328bdb2c>

  14 packages built successfully:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-filter-subpackage
- python38Packages.reproject
- python38Packages.spectral-cube
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-filter-subpackage
- python39Packages.reproject
- python39Packages.spectral-cube

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pytest-filter-subpackage/default.nix:38:3:
```
   |
38 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
