From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update python3Packages.dash* packages
Date: Sat, 14 Aug 2021 20:16:04 +0000
Message-ID: <133866.c898954398@nixpkgs.nixlore.dev>
In-Reply-To: <133866@nixpkgs.nixlore.dev>
References: <133866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133866#issuecomment-898954398
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133866` at 7e4e2367 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- python38Packages.dash
- python38Packages.dash-core-components
- python38Packages.dash-html-components
- python38Packages.dash-table
- python39Packages.dash
- python39Packages.dash-core-components
- python39Packages.dash-html-components
- python39Packages.dash-table

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dash-table/default.nix:19:0:
```
   |
19 |     description = "A First-Class Interactive DataTable for Dash";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dash-core-components/default.nix:19:0:
```
   |
19 |     description = "A dash component starter pack";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dash-html-components/default.nix:19:0:
```
   |
19 |     description = "HTML components for Dash";
   | ^
```
--------

Result of `nixpkgs-review pr 133866` at 7e4e2367 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- python38Packages.dash
- python38Packages.dash-core-components
- python38Packages.dash-html-components
- python38Packages.dash-table
- python39Packages.dash
- python39Packages.dash-core-components
- python39Packages.dash-html-components
- python39Packages.dash-table

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dash-table/default.nix:19:0:
```
   |
19 |     description = "A First-Class Interactive DataTable for Dash";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dash-core-components/default.nix:19:0:
```
   |
19 |     description = "A dash component starter pack";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dash-html-components/default.nix:19:0:
```
   |
19 |     description = "HTML components for Dash";
   | ^
```
