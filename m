From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pykickstart: init at 3.34
Date: Fri, 29 Apr 2022 10:40:32 +0000
Message-ID: <170064.r957554198@nixpkgs.nixlore.dev>
In-Reply-To: <170064@nixpkgs.nixlore.dev>
References: <170064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170064#pullrequestreview-957554198
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a semi-automatic executed nixpkgs-review with nixpkgs-review-checks extension. It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of nixpkgs-review pr 170064 run on x86_64-linux 1

2 packages built:

- python310Packages.pykickstart
- python39Packages.pykickstart

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.pykickstart:

got build log for '/nix/store/2m8rqrkcsscn6llxiapisgw1c7bkpqw2-python3.10-pykickstart-3.34' from 'daemon'
When evaluating attribute ‘python310Packages.pykickstart’:
warning: unused-argument
Unused argument: python.
Near pkgs/development/python-modules/pykickstart/default.nix:4:3:

────────────────────
  |
4 | , python
  |   ^
────────────────────
