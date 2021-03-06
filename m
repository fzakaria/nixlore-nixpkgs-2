From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 10.0.12 -> 10.0.13
Date: Sat, 06 Mar 2021 17:43:09 +0000
Message-ID: <115271.c791997951@nixpkgs.nixlore.dev>
In-Reply-To: <115271@nixpkgs.nixlore.dev>
References: <115271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115271#issuecomment-791997951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115271` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- torbrowser (tor-browser-bundle-bin)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

torbrowser:

warning: unused-argument
Unused argument: `python27`.
Near pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix:37:3:
```
   |
37 | , python27
   |   ^
```
