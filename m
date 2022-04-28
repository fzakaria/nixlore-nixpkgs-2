From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Thu, 28 Apr 2022 21:02:18 +0000
Message-ID: <170756.r957027837@nixpkgs.nixlore.dev>
In-Reply-To: <170756@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#pullrequestreview-957027837
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a semi-automatic executed nixpkgs-review with nixpkgs-review-checks extension. It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of nixpkgs-review pr 170756 run on x86_64-linux 1

8 packages built:

- python310Packages.duckdb-engine
- python310Packages.ibis-framework
- python310Packages.ipython-sql
- python310Packages.poetry-dynamic-versioning
- python39Packages.duckdb-engine
- python39Packages.ibis-framework
- python39Packages.ipython-sql
- python39Packages.poetry-dynamic-versioning

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.duckdb-engine:

got build log for '/nix/store/1n92xqmf4r3bky80xxm3wq0fa3cp8mns-python3.10-duckdb-engine-0.1.8' from 'daemon'
When evaluating attribute ‘python310Packages.duckdb-engine’:
warning: unused-argument
Unused argument: pytest.
Near pkgs/development/python-modules/duckdb-engine/default.nix:10:3:

────────────────────
   |
10 | , pytest
   |   ^
────────────────────
