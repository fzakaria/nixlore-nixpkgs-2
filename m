From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.stripe: 2.58.0 -> 2.60.0
Date: Fri, 20 Aug 2021 10:25:13 +0000
Message-ID: <134814.c902595631@nixpkgs.nixlore.dev>
In-Reply-To: <134814@nixpkgs.nixlore.dev>
References: <134814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134814#issuecomment-902595631
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134814` at 91635dea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.stripe
- python39Packages.stripe
- sourcehut.metasrht

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/stripe/default.nix:21:0:
```
   |
21 |     description = "Stripe Python bindings";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/stripe/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 134814` at 91635dea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.stripe
- python39Packages.stripe
- sourcehut.metasrht

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/stripe/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/stripe/default.nix:21:0:
```
   |
21 |     description = "Stripe Python bindings";
   | ^
```
