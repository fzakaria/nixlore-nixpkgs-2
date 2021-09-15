From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.angr: 9.0.9792 -> 9.0.9947
Date: Wed, 15 Sep 2021 20:57:46 +0000
Message-ID: <138046.c920370480@nixpkgs.nixlore.dev>
In-Reply-To: <138046@nixpkgs.nixlore.dev>
References: <138046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138046#issuecomment-920370480
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138046` at 8a5693dd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
--------

Result of `nixpkgs-review pr 138046` at 8a5693dd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python38Packages.ailment <https://gist.github.com/3a6a134304b8907b136fba5223ad76d5>
- python38Packages.angr <https://gist.github.com/e77f7f153cb11f037b28d1262054afe1>
- python38Packages.angrop <https://gist.github.com/a400b7f66e054ba9dac5990bb2722f85>
- python38Packages.cle <https://gist.github.com/789f633d49055de6dfa40ea4b56d21c2>
- python38Packages.pyvex <https://gist.github.com/1f12df13cc4eb08635b002c72c903006>
- python39Packages.ailment <https://gist.github.com/434a1482e1f9b559d1c89e3bcb96ed5a>
- python39Packages.angr <https://gist.github.com/b75f332b06ea6c235c8ccfd6c45e56f7>
- python39Packages.angrop <https://gist.github.com/24701258bd3ad51649ac0970181ea64f>
- python39Packages.cle <https://gist.github.com/2601cf8138029977035923bfba787a53>
- python39Packages.pyvex <https://gist.github.com/c5681e3b0af1ea9d11920ec387fef60c>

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
