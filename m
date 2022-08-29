From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.icontract: enable deal test, python3Packages.pyschemes: fix python3.10 compatibility
Date: Mon, 29 Aug 2022 19:48:33 +0000
Message-ID: <188851.c1230788811@nixpkgs.nixlore.dev>
In-Reply-To: <188851@nixpkgs.nixlore.dev>
References: <188851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188851#issuecomment-1230788811
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 188851` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages built:

- python310Packages.deal
- python310Packages.icontract
- python310Packages.pyschemes
- python310Packages.vaa
- python39Packages.deal
- python39Packages.icontract
- python39Packages.pyschemes
- python39Packages.vaa

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.deal:

got build log for '/nix/store/ip58qx49v9ck88y6nl1vqja116b89h3h-python3.10-deal-4.23.3' from 'daemon'
When evaluating attribute ‘python310Packages.deal’:
warning: unused-argument
Unused argument: `isort`.
Near pkgs/development/python-modules/deal/default.nix:9:3:
```
  |
9 | , isort
  |   ^
```
warning: unused-argument
Unused argument: `pytest-cov`.
Near pkgs/development/python-modules/deal/default.nix:11:3:
```
   |
11 | , pytest-cov
   |   ^
```
warning: unused-argument
Unused argument: `coverage`.
Near pkgs/development/python-modules/deal/default.nix:18:3:
```
   |
18 | , coverage
   |   ^
```
python310Packages.pyschemes:

got build log for '/nix/store/kamnznnf6rcs3sxapiyxw190g40bpqg4-python3.10-pyschemes-unstable-2017-11-08' from 'daemon'
When evaluating attribute ‘python310Packages.pyschemes’:
warning: unused-argument
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/pyschemes/default.nix:4:3:
```
  |
4 | , pythonAtLeast
  |   ^
```
python39Packages.deal:

got build log for '/nix/store/r7yrlaknd5nxz7xgb8jkp24wp6p396v8-python3.9-deal-4.23.3' from 'daemon'
When evaluating attribute ‘python39Packages.deal’:
warning: unused-argument
Unused argument: `isort`.
Near pkgs/development/python-modules/deal/default.nix:9:3:
```
  |
9 | , isort
  |   ^
```
warning: unused-argument
Unused argument: `pytest-cov`.
Near pkgs/development/python-modules/deal/default.nix:11:3:
```
   |
11 | , pytest-cov
   |   ^
```
warning: unused-argument
Unused argument: `coverage`.
Near pkgs/development/python-modules/deal/default.nix:18:3:
```
   |
18 | , coverage
   |   ^
```
python39Packages.pyschemes:

got build log for '/nix/store/llms3pc3ki1cz7ry157jv77sj8krldqn-python3.9-pyschemes-unstable-2017-11-08' from 'daemon'
When evaluating attribute ‘python39Packages.pyschemes’:
warning: unused-argument
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/pyschemes/default.nix:4:3:
```
  |
4 | , pythonAtLeast
  |   ^
```
