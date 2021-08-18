From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.holoviews: 1.14.4 -> 1.14.5
Date: Wed, 18 Aug 2021 19:55:05 +0000
Message-ID: <134665.c901388361@nixpkgs.nixlore.dev>
In-Reply-To: <134665@nixpkgs.nixlore.dev>
References: <134665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134665#issuecomment-901388361
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134665` at c9be54ba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.datashader
- python39Packages.datashader

  8 packages built successfully:

- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.intake
- python38Packages.nbsmoke
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.intake
- python39Packages.nbsmoke

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/holoviews/default.nix:44:0:
```
   |
44 |     description = "Python data analysis and visualization seamless and simple";
   | ^
```
--------

Result of `nixpkgs-review pr 134665` at c9be54ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- python38Packages.datashader
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.intake
- python38Packages.nbsmoke
- python39Packages.datashader
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.intake
- python39Packages.nbsmoke

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/holoviews/default.nix:44:0:
```
   |
44 |     description = "Python data analysis and visualization seamless and simple";
   | ^
```
