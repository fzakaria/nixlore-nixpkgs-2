From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.markdown2: 2.4.1 -> 2.4.3, address XSS issue SNYK-PYTHON-MARKDOWN2-2606985
Date: Mon, 05 Sep 2022 22:39:06 +0000
Message-ID: <188803.c1237508051@nixpkgs.nixlore.dev>
In-Reply-To: <188803@nixpkgs.nixlore.dev>
References: <188803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188803#issuecomment-1237508051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 188803` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

10 packages built:

- fava
- json-schema-for-humans (python310Packages.json-schema-for-humans)
- maestral-gui
- pyspread
- python310Packages.markdown2
- python310Packages.ramlfications
- python39Packages.json-schema-for-humans
- python39Packages.markdown2
- python39Packages.ramlfications
- urlwatch

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.ramlfications:

got build log for '/nix/store/vqhklfffld8h46jbbi3bp9hy01f512zb-python3.10-ramlfications-0.1.9' from 'daemon'
When evaluating attribute ‘python310Packages.ramlfications’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ramlfications/default.nix:19:5:
```
   |
19 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ramlfications/default.nix:16:
```
   |
16 |     description = "A Python RAML parser.";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.ramlfications:

got build log for '/nix/store/v6yjk8rg6ifxi81n9hbpm9ym0wac90dm-python3.9-ramlfications-0.1.9' from 'daemon'
When evaluating attribute ‘python39Packages.ramlfications’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ramlfications/default.nix:19:5:
```
   |
19 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ramlfications/default.nix:16:
```
   |
16 |     description = "A Python RAML parser.";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
