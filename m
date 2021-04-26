From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.poppler-qt5: 0.24.2 -> 21.1.0
Date: Mon, 26 Apr 2021 23:07:53 +0000
Message-ID: <120798.c827197187@nixpkgs.nixlore.dev>
In-Reply-To: <120798@nixpkgs.nixlore.dev>
References: <120798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120798#issuecomment-827197187
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120798` at 9a102640 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- frescobaldi
- krop
- python38Packages.poppler-qt5
- python39Packages.poppler-qt5

  4 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/poppler-qt5/default.nix:20:0:
```
   |
20 |   version = "21.1.0";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/poppler-qt5/default.nix:84:5:
```
   |
84 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/poppler-qt5/default.nix:83:5:
```
   |
83 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/development/python-modules/poppler-qt5/default.nix:15:3:
```
   |
15 | , substituteAll
   |   ^
```
--------

Result of `nixpkgs-review pr 120798` at 9a102640 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- frescobaldi
- krop
- python38Packages.poppler-qt5
- python39Packages.poppler-qt5

  4 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/poppler-qt5/default.nix:20:0:
```
   |
20 |   version = "21.1.0";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/poppler-qt5/default.nix:83:5:
```
   |
83 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/poppler-qt5/default.nix:84:5:
```
   |
84 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/development/python-modules/poppler-qt5/default.nix:15:3:
```
   |
15 | , substituteAll
   |   ^
```
