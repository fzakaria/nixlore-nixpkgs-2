From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authy: init at 1.8.3
Date: Tue, 16 Feb 2021 19:29:48 +0000
Message-ID: <113307.c780066681@nixpkgs.nixlore.dev>
In-Reply-To: <113307@nixpkgs.nixlore.dev>
References: <113307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113307#issuecomment-780066681
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113307` at 2bc137e7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- authy <https://gist.github.com/e7f7b73d69ec30c8e00742875059d734>

  2 suggestions:

- warning: unused-argument

Unused argument: `glibc`.
Near pkgs/applications/misc/authy/default.nix:2:56:
```
  |
2 | , dbus, electron_9, expat, fetchurl, gdk-pixbuf, glib, glibc, gtk3, lib
  |                                                        ^
```
- warning: unused-argument

Unused argument: `libpulseaudio`.
Near pkgs/applications/misc/authy/default.nix:3:43:
```
  |
3 | , libappindicator-gtk3, libdbusmenu-gtk3, libpulseaudio
  |                                           ^
```
