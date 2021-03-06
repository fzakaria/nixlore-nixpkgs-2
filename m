From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.somajo: 2.1.2 -> 2.1.3
Date: Sat, 06 Mar 2021 18:35:16 +0000
Message-ID: <115234.c792012516@nixpkgs.nixlore.dev>
In-Reply-To: <115234@nixpkgs.nixlore.dev>
References: <115234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115234#issuecomment-792012516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115234` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- python37Packages.somajo
- python38Packages.somajo
- python39Packages.somajo

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.somajo:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
