From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat-web: allow older openssl codecs
Date: Mon, 12 Sep 2022 19:53:51 +0000
Message-ID: <190964.c1244309917@nixpkgs.nixlore.dev>
In-Reply-To: <190964@nixpkgs.nixlore.dev>
References: <190964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190964#issuecomment-1244309917
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 190964` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- schildichat-desktop
- schildichat-desktop-wayland
- schildichat-web

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

schildichat-desktop:

got build log for '/nix/store/mwizggxkh7q4l5f7qsxl47dg62rnarbq-schildichat-desktop-1.10.12-sc.1' from 'daemon'
When evaluating attribute ‘schildichat-desktop’:
warning: unused-argument
Unused argument: `Security`.
Near pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix:14:3:
```
   |
14 | , Security
   |   ^
```
warning: unused-argument
Unused argument: `AppKit`.
Near pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix:15:3:
```
   |
15 | , AppKit
   |   ^
```
warning: unused-argument
Unused argument: `CoreServices`.
Near pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix:16:3:
```
   |
16 | , CoreServices
   |   ^
```
schildichat-desktop-wayland:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

got build log for '/nix/store/8q3hhsjyq41754l601gymj6yf4gyakdz-schildichat-desktop' from 'daemon'
When evaluating attribute ‘schildichat-desktop-wayland’:
warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:435:12:
```
    |
435 |          , paths
    |            ^
```
