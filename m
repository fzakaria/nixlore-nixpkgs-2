From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.flake8: don't run tests if older than python3.8
Date: Sat, 16 Oct 2021 18:27:39 +0000
Message-ID: <141761.c944976519@nixpkgs.nixlore.dev>
In-Reply-To: <141761@nixpkgs.nixlore.dev>
References: <141761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141761#issuecomment-944976519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 141761` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- multibootusb

1 package blacklisted:

- tests.writers

  1 package failed to build and already failed to build on hydra master:

- cq-editor: log was empty

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

tests.writers:

An empty (vendor) directory got detected.

If this is a go package try replacing vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
with vendorSha256 = null;
