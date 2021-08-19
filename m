From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.qtconsole: 5.1.0 -> 5.1.1
Date: Thu, 19 Aug 2021 20:19:59 +0000
Message-ID: <134743.c902216461@nixpkgs.nixlore.dev>
In-Reply-To: <134743@nixpkgs.nixlore.dev>
References: <134743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134743#issuecomment-902216461
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134743` at 32729ab1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- inkcut <https://gist.github.com/73b408fef06aa4a43023a1123902370f>
- python38Packages.skein <https://gist.github.com/98b6837935c659f24740be0f6b90f857>
- python39Packages.skein <https://gist.github.com/d3876caa08b6b5d5088d8ea280252cf0>

  1 package skipped due to time constraints:

- cq-editor

  9 packages built successfully:

- python38Packages.ansible-kernel
- python38Packages.jupyter
- python38Packages.qtconsole
- python38Packages.spyder
- python38Packages.vega
- python39Packages.ansible-kernel
- python39Packages.jupyter
- python39Packages.qtconsole
- python39Packages.vega

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/qtconsole/default.nix:32:0:
```
   |
32 |     description = "Jupyter Qt console";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134743` at 32729ab1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.skein <https://gist.github.com/4930527960807d733db5d33b9102a237>
- python39Packages.skein <https://gist.github.com/8898fe88d4cccbe8e0ce60ae2515ceb8>

  2 packages skipped due to time constraints:

- cq-editor
- ihaskell

  11 packages built successfully:

- inkcut
- inkscape-extensions.inkcut
- python38Packages.ansible-kernel
- python38Packages.jupyter
- python38Packages.qtconsole
- python38Packages.spyder
- python38Packages.vega
- python39Packages.ansible-kernel
- python39Packages.jupyter
- python39Packages.qtconsole
- python39Packages.vega

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/qtconsole/default.nix:32:0:
```
   |
32 |     description = "Jupyter Qt console";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
