From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy_models.*: add Croatian, Korean, Finnish and Ukrainian language models
Date: Fri, 24 Feb 2023 12:17:45 +0000
Message-ID: <215176.c1443607714@nixpkgs.nixlore.dev>
In-Reply-To: <215176@nixpkgs.nixlore.dev>
References: <215176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215176#issuecomment-1443607714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 215176` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- python310Packages.spacy-transformers: log was empty

6 packages built:

- python310Packages.pymorphy3
- python310Packages.pymorphy3-dicts-ru
- python310Packages.pymorphy3-dicts-uk
- python311Packages.pymorphy3
- python311Packages.pymorphy3-dicts-ru
- python311Packages.pymorphy3-dicts-uk

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.pymorphy3-dicts-ru:

got build log for '/nix/store/a07sbniranwmplgcmylp8h1k59zxjjhk-python3.10-pymorphy3-dicts-ru-2.4.417150.4580142' from 'daemon'
When evaluating attribute ‘python310Packages.pymorphy3-dicts-ru’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pymorphy3/dicts-ru.nix:18:
```
   |
18 |     description = "Russian dictionaries for pymorphy3";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python310Packages.pymorphy3-dicts-uk:

got build log for '/nix/store/maj3hn9x2499rv1y5i1arghb7z2yc9zy-python3.10-pymorphy3-dicts-uk-2.4.1.1.1663094765' from 'daemon'
When evaluating attribute ‘python310Packages.pymorphy3-dicts-uk’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pymorphy3/dicts-uk.nix:18:
```
   |
18 |     description = "Ukrainian dictionaries for pymorphy3";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python310Packages.pymorphy3:

got build log for '/nix/store/61xh5q4vrg0rg0kdcvmknk5irj562qa7-python3.10-pymorphy3-1.2.0' from 'daemon'
When evaluating attribute ‘python310Packages.pymorphy3’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pymorphy3/default.nix:29:
```
   |
29 |     description = "Morphological analyzer/inflection engine for Russian and Ukrainian";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python311Packages.pymorphy3-dicts-ru:

got build log for '/nix/store/khfh4vndpp8j1pdm5yvbv70a4g3vflnb-python3.11-pymorphy3-dicts-ru-2.4.417150.4580142' from 'daemon'
When evaluating attribute ‘python311Packages.pymorphy3-dicts-ru’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pymorphy3/dicts-ru.nix:18:
```
   |
18 |     description = "Russian dictionaries for pymorphy3";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python311Packages.pymorphy3-dicts-uk:

got build log for '/nix/store/dcva9ki54wzqz5flad2lw27ydi3an62z-python3.11-pymorphy3-dicts-uk-2.4.1.1.1663094765' from 'daemon'
When evaluating attribute ‘python311Packages.pymorphy3-dicts-uk’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pymorphy3/dicts-uk.nix:18:
```
   |
18 |     description = "Ukrainian dictionaries for pymorphy3";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python311Packages.pymorphy3:

got build log for '/nix/store/az1b8rmp1qfkw7iwqvx5b0wqkyan1by1-python3.11-pymorphy3-1.2.0' from 'daemon'
When evaluating attribute ‘python311Packages.pymorphy3’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pymorphy3/default.nix:29:
```
   |
29 |     description = "Morphological analyzer/inflection engine for Russian and Ukrainian";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md
