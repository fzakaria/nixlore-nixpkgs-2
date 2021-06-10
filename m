From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sqlfluff: init at 0.6.0
Date: Thu, 10 Jun 2021 01:48:15 +0000
Message-ID: <126432.c858217210@nixpkgs.nixlore.dev>
In-Reply-To: <126432@nixpkgs.nixlore.dev>
References: <126432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126432#issuecomment-858217210
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126432` at ca529d19 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.sqlfluff
- python39Packages.sqlfluff

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/sqlfluff/default.nix:51:0:
```
   |
51 |     description = "A SQL linter and auto-formatter for Humans";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/sqlfluff/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/sqlfluff/default.nix:15:3:
```
   |
15 | , pythonOlder
   |   ^
```
--------

Result of `nixpkgs-review pr 126432` at bd136be3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.sqlfluff
- python39Packages.sqlfluff

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/sqlfluff/default.nix:49:0:
```
   |
49 |     description = "A SQL linter and auto-formatter for Humans";
   | ^
```
