From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.angr: 9.0.9297 -> 9.0.9355
Date: Tue, 03 Aug 2021 22:38:19 +0000
Message-ID: <132579.c892211879@nixpkgs.nixlore.dev>
In-Reply-To: <132579@nixpkgs.nixlore.dev>
References: <132579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132579#issuecomment-892211879
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132579` at de42ea90 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 132579` at de42ea90 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python38Packages.ailment <https://gist.github.com/b340a58b4cb600a5e05871d91d949a43>
- python38Packages.angr <https://gist.github.com/bab6b22ed1ac217d3e46cefdedde2d9a>
- python38Packages.angrop <https://gist.github.com/6d4c4752bc41bfa665ef6eedee7f11e4>
- python38Packages.cle <https://gist.github.com/491e3940ebbecb2584bc24280c704afe>
- python38Packages.pyvex <https://gist.github.com/f7f41394321db4e63e5e6e20c5317c4c>
- python39Packages.ailment <https://gist.github.com/4a401b2a9a78e992776fbbfe7ed6ae77>
- python39Packages.angr <https://gist.github.com/81feac2e682413433b78b03a564b1745>
- python39Packages.angrop <https://gist.github.com/4fdbe4a660c7fc0acad9629631e40ac4>
- python39Packages.cle <https://gist.github.com/f1f9eede304eb99495d175eb995e0a44>
- python39Packages.pyvex <https://gist.github.com/8d227158ce9a757e616193ac9a7dd605>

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
