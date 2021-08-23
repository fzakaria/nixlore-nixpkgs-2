From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.param: 1.10.1 -> 1.11.1
Date: Mon, 23 Aug 2021 16:46:49 +0000
Message-ID: <135426.c903940362@nixpkgs.nixlore.dev>
In-Reply-To: <135426@nixpkgs.nixlore.dev>
References: <135426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135426#issuecomment-903940362
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135426` at e7e8eecf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.datashader
- python39Packages.datashader

  20 packages built successfully:

- python38Packages.colorcet
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.intake
- python38Packages.nbsmoke
- python38Packages.panel
- python38Packages.param
- python38Packages.pyct
- python38Packages.pyviz-comms
- python38Packages.runway-python
- python39Packages.colorcet
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.intake
- python39Packages.nbsmoke
- python39Packages.panel
- python39Packages.param
- python39Packages.pyct
- python39Packages.pyviz-comms
- python39Packages.runway-python

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/param/default.nix:23:0:
```
   |
23 |     description = "Declarative Python programming using Parameters";
   | ^
```
