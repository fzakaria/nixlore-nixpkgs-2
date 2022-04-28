From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.advocate: init at 1.0.0
Date: Thu, 28 Apr 2022 20:48:48 +0000
Message-ID: <170802.r957018265@nixpkgs.nixlore.dev>
In-Reply-To: <170802@nixpkgs.nixlore.dev>
References: <170802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170802#pullrequestreview-957018265
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a semi-automatic executed nixpkgs-review with nixpkgs-review-checks extension. It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of nixpkgs-review pr 170802 run on x86_64-linux 1

2 packages built:

- python310Packages.advocate
- python39Packages.advocate

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.advocate:

got build log for '/nix/store/m1z50cjigqgj1d5bhpdysy34231c8fcc-python3.10-advocate-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.advocate’:
warning: python-include-tests
Consider adding a checkPhase for tests, or if not feasible, pythonImportsCheck.

Near pkgs/development/python-modules/advocate/default.nix:38:

────────────────────
   |
38 |     description = "An SSRF-preventing wrapper around Python's requests library";
   | ^
────────────────────

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
