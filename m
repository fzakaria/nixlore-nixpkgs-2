From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.spyder-kernels: 1.10.3 -> 2.1.0
Date: Sun, 22 Aug 2021 19:34:08 +0000
Message-ID: <135289.c903319379@nixpkgs.nixlore.dev>
In-Reply-To: <135289@nixpkgs.nixlore.dev>
References: <135289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135289#issuecomment-903319379
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135289` at 2bccdaea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.spyder <https://gist.github.com/a12b8c8277c625c4fb31d92b7db447eb>

  1 package skipped due to time constraints:

- cq-editor

  2 packages built successfully:

- python38Packages.spyder-kernels
- python39Packages.spyder-kernels

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/spyder-kernels/default.nix:25:0:
```
   |
25 |     description = "Jupyter kernels for Spyder's console";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135289` at 2bccdaea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.spyder <https://gist.github.com/bdeb13ede84a602016eff4c66d7d2d0a>

  1 package skipped due to time constraints:

- cq-editor

  2 packages built successfully:

- python38Packages.spyder-kernels
- python39Packages.spyder-kernels

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/spyder-kernels/default.nix:25:0:
```
   |
25 |     description = "Jupyter kernels for Spyder's console";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
