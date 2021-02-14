From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-terminal: 3.38.2 -> 3.38.3
Date: Sun, 14 Feb 2021 19:02:12 +0000
Message-ID: <113139.c778824760@nixpkgs.nixlore.dev>
In-Reply-To: <113139@nixpkgs.nixlore.dev>
References: <113139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113139#issuecomment-778824760
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113139` at 97c77f4d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gnome3.gnome-terminal <https://gist.github.com/2741734966bbd65cd5729655e3d99f45> (gnome3.gnome_terminal)

  1 suggestion:

- warning: unused-argument

Unused argument: `glib`.
Near pkgs/desktops/gnome-3/core/gnome-terminal/default.nix:3:47:
```
  |
3 | , desktop-file-utils, itstool, wrapGAppsHook, glib, pcre2
  |                                               ^
```
