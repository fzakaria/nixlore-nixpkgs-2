From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 01 Mar 2021 15:51:39 +0000
Message-ID: <108354.c788056228@nixpkgs.nixlore.dev>
In-Reply-To: <108354@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#issuecomment-788056228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108354` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- libosmscout
- libpostal
- osmscout-server
- prime-server
- valhalla

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libosmscout:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/libraries/libosmscout/default.nix:1:32:
```
  |
1 | { lib, mkDerivation, fetchgit, fetchpatch, cmake, pkg-config
  |                                ^
```
