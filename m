From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.josepy: 1.8.0 -> 1.9.0
Date: Sat, 11 Sep 2021 16:39:56 +0000
Message-ID: <137252.c917435968@nixpkgs.nixlore.dev>
In-Reply-To: <137252@nixpkgs.nixlore.dev>
References: <137252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137252#issuecomment-917435968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 137252` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

17 packages built:

- certbot (python39Packages.certbot)
- certbot-full
- home-assistant
- python38Packages.acme
- python38Packages.certbot
- python38Packages.certbot-dns-cloudflare
- python38Packages.certbot-dns-rfc2136
- python38Packages.certbot-dns-route53
- python38Packages.hass-nabucasa
- python38Packages.josepy
- python39Packages.acme
- python39Packages.certbot-dns-cloudflare
- python39Packages.certbot-dns-rfc2136
- python39Packages.certbot-dns-route53
- python39Packages.hass-nabucasa
- python39Packages.josepy
- simp_le

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

certbot-full:

An empty (vendor) directory got detected.

If this is a go package try replacing vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
with vendorSha256 = null;
