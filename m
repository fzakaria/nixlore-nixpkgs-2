From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.percol: python3 support
Date: Fri, 19 Mar 2021 08:42:13 +0000
Message-ID: <115729.c802656409@nixpkgs.nixlore.dev>
In-Reply-To: <115729@nixpkgs.nixlore.dev>
References: <115729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115729#issuecomment-802656409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115729` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- python38Packages.cmigemo
- python38Packages.percol
- python39Packages.cmigemo
- python39Packages.percol

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.cmigemo:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
