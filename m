From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] angr dependencies: 9.0.5739 -> 9.0.5903
Date: Sat, 27 Feb 2021 12:37:43 +0000
Message-ID: <114046.c787066500@nixpkgs.nixlore.dev>
In-Reply-To: <114046@nixpkgs.nixlore.dev>
References: <114046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114046#issuecomment-787066500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114046` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

12 packages built:

- python37Packages.ailment
- python37Packages.archinfo
- python37Packages.claripy
- python37Packages.pyvex
- python38Packages.ailment
- python38Packages.archinfo
- python38Packages.claripy
- python38Packages.pyvex
- python39Packages.ailment
- python39Packages.archinfo
- python39Packages.claripy
- python39Packages.pyvex

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.ailment:

When evaluating attribute ‘python37Packages.ailment’:
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.ailment:

When evaluating attribute ‘python38Packages.ailment’:
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.ailment:

When evaluating attribute ‘python39Packages.ailment’:
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
