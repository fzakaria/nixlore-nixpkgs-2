From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.langcodes: 2.1.0 -> 3.1.0
Date: Sun, 21 Mar 2021 22:08:04 +0000
Message-ID: <115783.c803668115@nixpkgs.nixlore.dev>
In-Reply-To: <115783@nixpkgs.nixlore.dev>
References: <115783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115783#issuecomment-803668115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115783` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- python38Packages.wordfreq: log was empty
- python39Packages.wordfreq: log was empty

2 packages built:

- python38Packages.langcodes
- python39Packages.langcodes

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.langcodes:

warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.051s’
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md
