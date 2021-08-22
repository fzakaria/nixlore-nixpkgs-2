From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.pyodbc: 4.0.31 -> 4.0.32
Date: Sun, 22 Aug 2021 17:38:16 +0000
Message-ID: <135174.c903304098@nixpkgs.nixlore.dev>
In-Reply-To: <135174@nixpkgs.nixlore.dev>
References: <135174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135174#issuecomment-903304098
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135174` at 763f9227 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyodbc
- python39Packages.pyodbc

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyodbc/default.nix:18:0:
```
   |
18 |     description = "Python ODBC module to connect to almost any database";
   | ^
```
--------

Result of `nixpkgs-review pr 135174` at 763f9227 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyodbc
- python39Packages.pyodbc

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyodbc/default.nix:18:0:
```
   |
18 |     description = "Python ODBC module to connect to almost any database";
   | ^
```
