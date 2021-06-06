From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.material-shell: 12 -> 40.a
Date: Sun, 06 Jun 2021 17:54:58 +0000
Message-ID: <125975.c855436818@nixpkgs.nixlore.dev>
In-Reply-To: <125975@nixpkgs.nixlore.dev>
References: <125975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125975#issuecomment-855436818
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125975` at a7dd7bf5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnomeExtensions.material-shell

  1 suggestion:

- warning: unused-argument

Unused argument: `nix-gitignore`.
Near pkgs/desktops/gnome/extensions/material-shell/default.nix:1:39:
```
  |
1 | { stdenv, pkgs, lib, fetchFromGitHub, nix-gitignore, gnome, glib, nodejs }:
  |                                       ^
```
--------

Result of `nixpkgs-review pr 125975` at a7dd7bf5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnomeExtensions.material-shell
