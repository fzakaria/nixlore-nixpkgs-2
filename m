From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-todo: 40.0 -> 40.1
Date: Thu, 17 Jun 2021 14:59:49 +0000
Message-ID: <127223.c863314022@nixpkgs.nixlore.dev>
In-Reply-To: <127223@nixpkgs.nixlore.dev>
References: <127223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127223#issuecomment-863314022
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127223` at a8d97889 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnome.gnome-todo

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/desktops/gnome/apps/gnome-todo/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Gtk-3.0' doesn't match anything in file 'src/meson.build'
Near pkgs/desktops/gnome/apps/gnome-todo/default.nix:79:0:
```
   |
79 |     description = "Personal task manager for GNOME";
   | ^
```
--------

Result of `nixpkgs-review pr 127223` at a8d97889 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnome.gnome-todo
