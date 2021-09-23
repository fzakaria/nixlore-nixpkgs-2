From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.mechanize: 0.4.6 -> 0.4.7
Date: Thu, 23 Sep 2021 04:23:29 +0000
Message-ID: <139078.c925498346@nixpkgs.nixlore.dev>
In-Reply-To: <139078@nixpkgs.nixlore.dev>
References: <139078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139078#issuecomment-925498346
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139078` at 9c41b720 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- calibre
- kmymoney
- python38Packages.mechanize
- python38Packages.suseapi
- python38Packages.weboob
- python38Packages.woob
- python39Packages.mechanize
- python39Packages.suseapi
- python39Packages.weboob
- python39Packages.woob

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mechanize/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/mechanize/default.nix:21:0:
```
   |
21 |     description = "Stateful programmatic web browsing in Python";
   | ^
```
--------

Result of `nixpkgs-review pr 139078` at 9c41b720 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- calibre
- kmymoney
- python38Packages.mechanize
- python38Packages.suseapi
- python38Packages.weboob
- python38Packages.woob
- python39Packages.mechanize
- python39Packages.suseapi
- python39Packages.weboob
- python39Packages.woob

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/mechanize/default.nix:21:0:
```
   |
21 |     description = "Stateful programmatic web browsing in Python";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mechanize/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
