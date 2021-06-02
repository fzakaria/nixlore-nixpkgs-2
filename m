From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.angr: 9.0.7491 -> 9.0.7833
Date: Wed, 02 Jun 2021 10:33:27 +0000
Message-ID: <125348.c852915689@nixpkgs.nixlore.dev>
In-Reply-To: <125348@nixpkgs.nixlore.dev>
References: <125348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125348#issuecomment-852915689
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125348` at 251ee3d7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python38Packages.ailment <https://gist.github.com/abb09d991a3e1fe95479f1a588693fa2>
- python38Packages.angr <https://gist.github.com/d019ff1b81d17c95e8fbe7d8c1f1273f>
- python38Packages.angrop <https://gist.github.com/de9120fbf17a102cfef3ca71a6b5a100>
- python38Packages.cle <https://gist.github.com/bbba5bcb90fc1f56d44e1f02a076b409>
- python38Packages.pyvex <https://gist.github.com/ee67d2df8dd04b3fdc2394a0020fb19b>
- python39Packages.ailment <https://gist.github.com/8b9a86b2b9b624ab714d522ab0dfe01d>
- python39Packages.angr <https://gist.github.com/b425cf6dc988828fe1116e4adeee589d>
- python39Packages.angrop <https://gist.github.com/4f74d17350493f17c1a2bf9f6b12a33f>
- python39Packages.cle <https://gist.github.com/5b864c62006de1f2c0b370233d387de9>
- python39Packages.pyvex <https://gist.github.com/3adf695439a71f6cef0179c521fc69e0>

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

Result of `nixpkgs-review pr 125348` at 251ee3d7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ailment/default.nix:27:0:
```
   |
27 |     description = "The angr Intermediate Language";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'from distutils.core import setup' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/angrop/default.nix:41:0:
```
   |
41 |     description = "ROP gadget finder and chain builder";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'packages=['angrop'],' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/angrop/default.nix:41:0:
```
   |
41 |     description = "ROP gadget finder and chain builder";
   | ^
```
