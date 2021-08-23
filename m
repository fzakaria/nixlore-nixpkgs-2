From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.pyviz-comms: 0.7.6 -> 2.1.0
Date: Mon, 23 Aug 2021 08:22:38 +0000
Message-ID: <135233.c903550030@nixpkgs.nixlore.dev>
In-Reply-To: <135233@nixpkgs.nixlore.dev>
References: <135233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135233#issuecomment-903550030
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135233` at 01a88ed7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.datashader
- python39Packages.datashader

  12 packages built successfully:

- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.intake
- python38Packages.nbsmoke
- python38Packages.panel
- python38Packages.pyviz-comms
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.intake
- python39Packages.nbsmoke
- python39Packages.panel
- python39Packages.pyviz-comms

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyviz-comms/default.nix:27:0:
```
   |
27 |     description = "Launch jobs, organize the output, and dissect the results";
   | ^
```
