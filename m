From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sieveshell: 0.6 -> 0.7
Date: Fri, 05 Mar 2021 23:15:27 +0000
Message-ID: <115207.c791782957@nixpkgs.nixlore.dev>
In-Reply-To: <115207@nixpkgs.nixlore.dev>
References: <115207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115207#issuecomment-791782957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115207` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- python37Packages.managesieve
- sieveshell (python38Packages.managesieve)
- python39Packages.managesieve

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.managesieve:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/managesieve/default.nix:23:5:
```
   |
23 |     license     = with licenses; [ gpl3 psfl ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md
