From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: 0.12.0 -> 0.12.2
Date: Thu, 18 Feb 2021 20:26:14 +0000
Message-ID: <113639.c781613886@nixpkgs.nixlore.dev>
In-Reply-To: <113639@nixpkgs.nixlore.dev>
References: <113639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113639#issuecomment-781613886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113639` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- gonic

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gonic:

Unused argument: `transcodingSupport`.
Near pkgs/servers/gonic/default.nix:10:3:
```
   |
10 | , transcodingSupport ? true, ffmpeg }:
   |   ^
```
Unused argument: `ffmpeg`.
Near pkgs/servers/gonic/default.nix:10:30:
```
   |
10 | , transcodingSupport ? true, ffmpeg }:
   |                              ^
```
