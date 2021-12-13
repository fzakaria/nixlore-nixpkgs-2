From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-*: 1.9.6 -> 1.9.7
Date: Mon, 13 Dec 2021 16:37:02 +0000
Message-ID: <150558.c992659747@nixpkgs.nixlore.dev>
In-Reply-To: <150558@nixpkgs.nixlore.dev>
References: <150558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150558#issuecomment-992659747
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 150558` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- element-desktop
- element-desktop-wayland
```
 nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/sumner/.cache/nixpkgs-review/pr-150558/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/cj06wjiha7ab79iiqcppqpz3k3l6rqrd-source.drv':
         specified: sha256-EUH7Pm2e/5+m/MLxg04Kup2+mpFx4mbht2mpQ6rd2LU=
            got:    sha256-bUzIIPNVgK2whQJoEZOaoa+jsJx4No+xji6hXK6wxFY=
error: 1 dependencies of derivation '/nix/store/1b1dwz9k1zmh59zx3kqcjpm95cb2b2i7-offline.drv' failed to build
error: 2 dependencies of derivation '/nix/store/pwkzn0cmrfib9s13gnalq2mp8x77cwm6-element-desktop-modules-1.9.7.drv' failed to build
error: 3 dependencies of derivation '/nix/store/7jf9cyqv74p912saakr838g5rknhyvl7-element-desktop-1.9.7.drv' failed to build
error: 3 dependencies of derivation '/nix/store/drvf7xwz4667lh6lhszzyvd4s22fy2i5-element-desktop-1.9.7.drv' failed to build
error: 2 dependencies of derivation '/nix/store/fbww6ilcvgqvdck0i6il49rbdam3dj85-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/150558

2 packages failed to build:
element-desktop element-desktop-wayland
```
