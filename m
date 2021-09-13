From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.flufl_i18n: 3.1.5 -> 3.2
Date: Mon, 13 Sep 2021 08:03:14 +0000
Message-ID: <137619.c917940655@nixpkgs.nixlore.dev>
In-Reply-To: <137619@nixpkgs.nixlore.dev>
References: <137619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137619#issuecomment-917940655
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137619` at 40ef4b47 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- mailman <https://gist.github.com/13be1eb5fcfe1c5947bd1928c7dc7688>
- python38Packages.mailman <https://gist.github.com/8dcab62c14a65ce08407086add164377>
- python38Packages.mailman-hyperkitty <https://gist.github.com/16293ba6823d15f49b0aea3dc06157e3>
- python39Packages.mailman <https://gist.github.com/bf5a9be307aabbc3df93afb79415a1d6>
- python39Packages.mailman-hyperkitty <https://gist.github.com/c4848c9d3dd4565f1d84520879b24077>

  2 packages built successfully:

- python38Packages.flufl_i18n
- python39Packages.flufl_i18n

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/flufl/i18n.nix:9:3:
```
  |
9 |   doCheck = false;
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flufl/i18n.nix:9:3:
```
  |
9 |   doCheck = false;
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137619` at 40ef4b47 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- mailman <https://gist.github.com/048a8d91395373d027f2f5bc883fcf2b>
- python38Packages.mailman <https://gist.github.com/b1abac6ca9964f3d9d659a283f787c1d>
- python38Packages.mailman-hyperkitty <https://gist.github.com/244e7dd396d0b4b4d28e9aa9a53620bb>
- python39Packages.mailman <https://gist.github.com/d354fc806e8d6488d423b9f6c43d85af>
- python39Packages.mailman-hyperkitty <https://gist.github.com/2f0a399d16a9723e64c6327d61a7b8bd>

  2 packages built successfully:

- python38Packages.flufl_i18n
- python39Packages.flufl_i18n

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/flufl/i18n.nix:9:3:
```
  |
9 |   doCheck = false;
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flufl/i18n.nix:9:3:
```
  |
9 |   doCheck = false;
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
