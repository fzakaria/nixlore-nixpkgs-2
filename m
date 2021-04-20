From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mysql-connector: 8.0.23 -> 8.0.24 and remove myself as maintainer
Date: Tue, 20 Apr 2021 11:31:58 +0000
Message-ID: <119937.c823200392@nixpkgs.nixlore.dev>
In-Reply-To: <119937@nixpkgs.nixlore.dev>
References: <119937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119937#issuecomment-823200392
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119937` at 8c4c6f92 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.mysql-connector
- python39Packages.mysql-connector

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mysql-connector/default.nix:32:5:
```
   |
32 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/mysql-connector/default.nix:24:0:
```
   |
24 |     description = "A MySQL driver";
   | ^
```
--------

Result of `nixpkgs-review pr 119937` at 8c4c6f92 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.mysql-connector
- python39Packages.mysql-connector

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mysql-connector/default.nix:32:5:
```
   |
32 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/mysql-connector/default.nix:24:0:
```
   |
24 |     description = "A MySQL driver";
   | ^
```
