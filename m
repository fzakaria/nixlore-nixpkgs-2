From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.angr: 9.0.9506 -> 9.0.9572
Date: Wed, 25 Aug 2021 08:45:11 +0000
Message-ID: <135635.c905305828@nixpkgs.nixlore.dev>
In-Reply-To: <135635@nixpkgs.nixlore.dev>
References: <135635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135635#issuecomment-905305828
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135635` at 0bd9ae36 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python38Packages.ailment <https://gist.github.com/e266bad86f553af392bc9c66d3726425>
- python38Packages.angr <https://gist.github.com/8ec7aff1cbdaac4540d58f721490f392>
- python38Packages.angrop <https://gist.github.com/f861385cc7aff3cca2836842b8570de6>
- python38Packages.cle <https://gist.github.com/496de94fe47cce60802902ccb8e161f4>
- python38Packages.pyvex <https://gist.github.com/7845b5f6de8649ecfd6857dec6a9601d>
- python39Packages.ailment <https://gist.github.com/f20a080a33d4d2241843bba8c0ea3d4d>
- python39Packages.angr <https://gist.github.com/e75f1310c0770f105bdb724cd57014a9>
- python39Packages.angrop <https://gist.github.com/b900b55f963b8b0e289d865e3518d70a>
- python39Packages.cle <https://gist.github.com/c7a3de32d4855b293309d812e1ff0966>
- python39Packages.pyvex <https://gist.github.com/8f6352faf6e73d3122542fbe3a16f6d0>

  4 packages built successfully:

- python38Packages.archinfo
- python38Packages.claripy
- python39Packages.archinfo
- python39Packages.claripy

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ailment/default.nix:27:0:
```
   |
27 |     description = "The angr Intermediate Language";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135635` at 0bd9ae36 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built successfully:

- python38Packages.ailment
- python38Packages.angr
- python38Packages.angrop
- python38Packages.archinfo
- python38Packages.claripy
- python38Packages.cle
- python38Packages.pyvex
- python39Packages.ailment
- python39Packages.angr
- python39Packages.angrop
- python39Packages.archinfo
- python39Packages.claripy
- python39Packages.cle
- python39Packages.pyvex

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ailment/default.nix:27:0:
```
   |
27 |     description = "The angr Intermediate Language";
   | ^
```
