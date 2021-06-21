From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 6.10 -> 6.11
Date: Mon, 21 Jun 2021 23:54:17 +0000
Message-ID: <127627.c865421823@nixpkgs.nixlore.dev>
In-Reply-To: <127627@nixpkgs.nixlore.dev>
References: <127627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127627#issuecomment-865421823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 127627` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

11 packages built:

- lutris
- lutris-free
- lutris-unwrapped
- pipelight
- wine-staging
- winePackages.staging
- winePackages.unstable
- wineWowPackages.staging
- wineWowPackages.unstable
- yabridge
- yabridgectl

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

lutris:

An empty (vendor) directory got detected.

If this is a go package try replacing vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
with vendorSha256 = null;
