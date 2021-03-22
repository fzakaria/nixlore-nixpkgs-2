From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.unite: 45 -> 47
Date: Mon, 22 Mar 2021 23:14:03 +0000
Message-ID: <117292.c804456487@nixpkgs.nixlore.dev>
In-Reply-To: <117292@nixpkgs.nixlore.dev>
References: <117292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117292#issuecomment-804456487
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117292` at bb5bfd42 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnomeExtensions.unite

  1 suggestion:

- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/desktops/gnome-3/extensions/unite/default.nix:1:54:
```
  |
1 | { lib, stdenv, gnome3, fetchFromGitHub, xprop, glib, coreutils }:
  |                                                      ^
```
