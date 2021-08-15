From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.gspread: 3.7.0 -> 4.0.1
Date: Sun, 15 Aug 2021 22:18:39 +0000
Message-ID: <134165.c899117492@nixpkgs.nixlore.dev>
In-Reply-To: <134165@nixpkgs.nixlore.dev>
References: <134165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134165#issuecomment-899117492
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134165` at 26036248 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.gspread
- python39Packages.gspread

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/gspread/default.nix:21:0:
```
   |
21 |     description = "Google Spreadsheets client library";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gspread/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 134165` at 26036248 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.gspread
- python39Packages.gspread

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/gspread/default.nix:21:0:
```
   |
21 |     description = "Google Spreadsheets client library";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gspread/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
