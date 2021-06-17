From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.angr: 9.0.7912 -> 9.0.8021
Date: Thu, 17 Jun 2021 12:12:10 +0000
Message-ID: <127206.c863186621@nixpkgs.nixlore.dev>
In-Reply-To: <127206@nixpkgs.nixlore.dev>
References: <127206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127206#issuecomment-863186621
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127206` at fa053ec7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python38Packages.ailment <https://gist.github.com/98e94c05fcc03741537a0a63fc8a5eeb>
- python38Packages.angr <https://gist.github.com/5133b24d1ff250bf73517c4cf35a9d49>
- python38Packages.angrop <https://gist.github.com/ae11d82c08bcc2b4444fc5c3bbf62446>
- python38Packages.cle <https://gist.github.com/1af4e67958f526380edea3e3d2ea825f>
- python38Packages.pyvex <https://gist.github.com/eb79627533667ad11b0eae132639cd68>
- python39Packages.ailment <https://gist.github.com/1ebbfab8813ad91e94efbe459cf66273>
- python39Packages.angr <https://gist.github.com/8389e898684a7dc45c2603b20e21062a>
- python39Packages.angrop <https://gist.github.com/99387327c6c928fa765a8d103734a04c>
- python39Packages.cle <https://gist.github.com/a2700498bdf68f14b8ddfa7edb033c9b>
- python39Packages.pyvex <https://gist.github.com/1dd2e8a9319652de87380a480487bc00>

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

Result of `nixpkgs-review pr 127206` at fa053ec7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
