From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-sanic: 1.6.2 -> 1.7.0
Date: Sat, 27 Feb 2021 23:56:16 +0000
Message-ID: <114604.c787206285@nixpkgs.nixlore.dev>
In-Reply-To: <114604@nixpkgs.nixlore.dev>
References: <114604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114604#issuecomment-787206285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114604` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

10 packages built:

- python37Packages.entrance
- python37Packages.entrance-with-router-features
- python37Packages.pytest-sanic
- python37Packages.sanic
- python37Packages.sanic-auth
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.pytest-sanic
- python38Packages.sanic
- python38Packages.sanic-auth

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.entrance:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.entrance-with-router-features:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.entrance:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.entrance-with-router-features:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
