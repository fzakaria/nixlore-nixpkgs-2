From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.html5-parser: 0.4.9 -> 0.4.10
Date: Wed, 22 Sep 2021 21:59:43 +0000
Message-ID: <139019.c925360705@nixpkgs.nixlore.dev>
In-Reply-To: <139019@nixpkgs.nixlore.dev>
References: <139019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139019#issuecomment-925360705
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139019` at 06893ada run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- calibre
- grab-site
- python38Packages.html5-parser
- python39Packages.html5-parser

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/html5-parser/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/html5-parser/default.nix:18:0:
```
   |
18 |     description = "Fast C based HTML 5 parsing for python";
   | ^
```
--------

Result of `nixpkgs-review pr 139019` at 06893ada run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- calibre
- grab-site
- python38Packages.html5-parser
- python39Packages.html5-parser

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/html5-parser/default.nix:18:0:
```
   |
18 |     description = "Fast C based HTML 5 parsing for python";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/html5-parser/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
