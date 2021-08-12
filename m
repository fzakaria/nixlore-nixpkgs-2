From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chess: init at 1.6.1
Date: Thu, 12 Aug 2021 19:07:38 +0000
Message-ID: <133578.c897896317@nixpkgs.nixlore.dev>
In-Reply-To: <133578@nixpkgs.nixlore.dev>
References: <133578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133578#issuecomment-897896317
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133578` at 555f58a5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.python-chess
- python39Packages.python-chess

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/python-chess/default.nix:22:0:
```
   |
22 |     description = "A chess library for Python, with move generation, move validation, and support for common formats.";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/python-chess/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 133578` at c8697d07 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.chess
- python39Packages.chess
