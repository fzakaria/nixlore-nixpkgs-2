From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] pythonPackages.drf-yasg: does not depend on packaging
Date: Sat, 20 Mar 2021 19:37:12 +0000
Message-ID: <117055.c803452565@nixpkgs.nixlore.dev>
In-Reply-To: <117055@nixpkgs.nixlore.dev>
References: <117055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117055#issuecomment-803452565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117055` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- python38Packages.drf-yasg
- python39Packages.drf-yasg

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.drf-yasg:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md
