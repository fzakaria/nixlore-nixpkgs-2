From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.angr: 9.0.8021 -> 9.0.8761
Date: Wed, 07 Jul 2021 09:51:06 +0000
Message-ID: <129512.c875462230@nixpkgs.nixlore.dev>
In-Reply-To: <129512@nixpkgs.nixlore.dev>
References: <129512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129512#issuecomment-875462230
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129512` at 05f7b916 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python38Packages.ailment <https://gist.github.com/b1ba8741edbd89c7bcacc05ebde1b54f>
- python38Packages.angr <https://gist.github.com/b57d3f9ca86af743d55ed6d046e1c540>
- python38Packages.angrop <https://gist.github.com/8a367cd310c7aba8fb13b6447948eecf>
- python38Packages.cle <https://gist.github.com/0fe6d9080f042e9e7d1eae37375cbefe>
- python38Packages.pyvex <https://gist.github.com/96a71c955a70d26de1ef7a9724b0de96>
- python39Packages.ailment <https://gist.github.com/0b9a999707cef99de4f25daf6f0f53b7>
- python39Packages.angr <https://gist.github.com/fa6c27acc543a70d466c1d8ba2b4b1d9>
- python39Packages.angrop <https://gist.github.com/8bcd4bb90550c546e19424eebc668275>
- python39Packages.cle <https://gist.github.com/ca23ef3366f5e197f9b3ee78948f07e8>
- python39Packages.pyvex <https://gist.github.com/2daf553c0ede49040bd847138db597cc>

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

Result of `nixpkgs-review pr 129512` at 05f7b916 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
