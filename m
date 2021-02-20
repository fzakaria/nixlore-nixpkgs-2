From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] softmaker-office: 1020 -> 1030
Date: Sat, 20 Feb 2021 03:14:55 +0000
Message-ID: <113705.c782548042@nixpkgs.nixlore.dev>
In-Reply-To: <113705@nixpkgs.nixlore.dev>
References: <113705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113705#issuecomment-782548042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113705` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- freeoffice
- softmaker-office

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

freeoffice:

Unused argument: `fetchurl`.
Near pkgs/applications/office/softmaker/generic.nix:1:16:
```
  |
1 | { lib, stdenv, fetchurl, autoPatchelfHook, makeDesktopItem, makeWrapper, copyDesktopItems
  |                ^
```
softmaker-office:

Unused argument: `fetchurl`.
Near pkgs/applications/office/softmaker/generic.nix:1:16:
```
  |
1 | { lib, stdenv, fetchurl, autoPatchelfHook, makeDesktopItem, makeWrapper, copyDesktopItems
  |                ^
```
Please remove fetchurl from inputs.
