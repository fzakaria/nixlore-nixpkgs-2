From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.click-help-colors: 0.9.1 -> 0.9.2
Date: Mon, 21 Aug 2023 20:46:11 +0000
Message-ID: <250570.c1687020250@nixpkgs.nixlore.dev>
In-Reply-To: <250570@nixpkgs.nixlore.dev>
References: <250570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250570#issuecomment-1687020250
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 250570` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages built:

- python310Packages.click-help-colors
- python310Packages.click-help-colors.dist
- python310Packages.gradient
- python310Packages.gradient.dist
- python311Packages.click-help-colors
- python311Packages.click-help-colors.dist
- python311Packages.gradient
- python311Packages.gradient.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.gradient.dist:

got build log for '/nix/store/9alwl0fb0ks736bd40vcnp711ly1fpq5-python3.10-gradient-2.0.6-dist' from 'daemon'
When evaluating attribute ‘python310Packages.gradient.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/gradient/default.nix:75:
```
   |
75 |     description = "The command line interface for Gradient";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.gradient:

got build log for '/nix/store/v25rkcbvnvfpdsgp6v5pcm50qa18rklm-python3.10-gradient-2.0.6' from 'daemon'
When evaluating attribute ‘python310Packages.gradient’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/gradient/default.nix:75:
```
   |
75 |     description = "The command line interface for Gradient";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.gradient.dist:

got build log for '/nix/store/s467w3nld253cfkwcmwvq6qwmlf405k7-python3.11-gradient-2.0.6-dist' from 'daemon'
When evaluating attribute ‘python311Packages.gradient.dist’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/gradient/default.nix:75:
```
   |
75 |     description = "The command line interface for Gradient";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python311Packages.gradient:

got build log for '/nix/store/af6iypdw55zap78gg3lq82mll3y1hhg2-python3.11-gradient-2.0.6' from 'daemon'
When evaluating attribute ‘python311Packages.gradient’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/gradient/default.nix:75:
```
   |
75 |     description = "The command line interface for Gradient";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
