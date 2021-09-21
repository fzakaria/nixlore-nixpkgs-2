From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.angr: 9.0.9947 -> 9.0.10010
Date: Tue, 21 Sep 2021 21:15:32 +0000
Message-ID: <138839.c924389790@nixpkgs.nixlore.dev>
In-Reply-To: <138839@nixpkgs.nixlore.dev>
References: <138839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138839#issuecomment-924389790
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138839` at c0d5bb2a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python38Packages.ailment <https://gist.github.com/7b5bedecd28c1e1e9a08ddc4f831e11e>
- python38Packages.angr <https://gist.github.com/75dc7c5edabe5e72bc5f5b622acc2728>
- python38Packages.angrop <https://gist.github.com/ead9bd14652a7562d3ad5616b500de58>
- python38Packages.cle <https://gist.github.com/a582b2038773dc29b23db50e45e1c10f>
- python38Packages.pyvex <https://gist.github.com/6ccc76d5012e7e04397f29c9abfaf878>
- python39Packages.ailment <https://gist.github.com/07111c3cd6dc38e6e9eb08fd1e3d5c05>
- python39Packages.angr <https://gist.github.com/7cdb37baea0240c5eaf62fba57b13a48>
- python39Packages.angrop <https://gist.github.com/348b78ef56dd67ad8a9cbd6ff12693e0>
- python39Packages.cle <https://gist.github.com/ad33f1327a22fed2292b7457b635fea5>
- python39Packages.pyvex <https://gist.github.com/a16e58f4744d1e0577449e50e946bb64>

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

Result of `nixpkgs-review pr 138839` at c0d5bb2a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
