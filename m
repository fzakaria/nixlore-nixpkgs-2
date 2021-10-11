From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine{Unstable,Staging}: 6.17 -> 6.19
Date: Mon, 11 Oct 2021 13:31:52 +0000
Message-ID: <141111.c940036055@nixpkgs.nixlore.dev>
In-Reply-To: <141111@nixpkgs.nixlore.dev>
References: <141111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141111#issuecomment-940036055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 141111` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

14 packages built:

- grapejuice
- lutris
- lutris-free
- lutris-unwrapped
- pipelight
- wine-staging
- wine64Packages.staging
- wine64Packages.unstable
- winePackages.staging
- winePackages.unstable
- wineWowPackages.staging
- wineWowPackages.unstable
- yabridge
- yabridgectl

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

lutris-free:

An empty (vendor) directory got detected.

If this is a go package try replacing vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
with vendorSha256 = null;

lutris:

An empty (vendor) directory got detected.

If this is a go package try replacing vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
with vendorSha256 = null;
