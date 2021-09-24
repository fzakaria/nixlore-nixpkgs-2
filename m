From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.sphinxcontrib_httpdomain: 1.7.0 -> 1.8.0
Date: Fri, 24 Sep 2021 00:32:19 +0000
Message-ID: <139256.c926259056@nixpkgs.nixlore.dev>
In-Reply-To: <139256@nixpkgs.nixlore.dev>
References: <139256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139256#issuecomment-926259056
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139256` at d28e026f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.sphinxcontrib-openapi
- python38Packages.sphinxcontrib_httpdomain
- python39Packages.sphinxcontrib-openapi
- python39Packages.sphinxcontrib_httpdomain

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/sphinxcontrib_httpdomain/default.nix:23:0:
```
   |
23 |     description = "Provides a Sphinx domain for describing RESTful HTTP APIs";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sphinxcontrib_httpdomain/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 139256` at d28e026f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.sphinxcontrib-openapi
- python38Packages.sphinxcontrib_httpdomain
- python39Packages.sphinxcontrib-openapi
- python39Packages.sphinxcontrib_httpdomain

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sphinxcontrib_httpdomain/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/sphinxcontrib_httpdomain/default.nix:23:0:
```
   |
23 |     description = "Provides a Sphinx domain for describing RESTful HTTP APIs";
   | ^
```
