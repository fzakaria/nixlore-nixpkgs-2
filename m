From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slither-analyzer: 0.6.14 -> 0.7.0
Date: Wed, 03 Feb 2021 12:28:34 +0000
Message-ID: <108610.c772471908@nixpkgs.nixlore.dev>
In-Reply-To: <108610@nixpkgs.nixlore.dev>
References: <108610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108610#issuecomment-772471908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108610` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- python37Packages.slither-analyzer: log https://termbin.com/cfbc <https://termbin.com/cfbc>
- slither-analyzer: log https://termbin.com/ubly <https://termbin.com/ubly>
- (python38Packages.slither-analyzer): log was empty
- python39Packages.slither-analyzer: log https://termbin.com/czuq <https://termbin.com/czuq>

3 packages built:

- python37Packages.crytic-compile
- python38Packages.crytic-compile
- python39Packages.crytic-compile

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.crytic-compile:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'version="0.1.9",' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
warning: unclear-gpl
`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/crytic-compile/default.nix:28:5:
```
   |
28 |     license = licenses.agpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.crytic-compile:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'version="0.1.9",' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
warning: unclear-gpl
`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/crytic-compile/default.nix:28:5:
```
   |
28 |     license = licenses.agpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.crytic-compile:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'version="0.1.9",' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
warning: unclear-gpl
`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/crytic-compile/default.nix:28:5:
```
   |
28 |     license = licenses.agpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
