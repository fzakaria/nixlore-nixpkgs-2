From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.topicons-plus: 22 -> 27
Date: Fri, 02 Apr 2021 11:37:20 +0000
Message-ID: <118306.c812493369@nixpkgs.nixlore.dev>
In-Reply-To: <118306@nixpkgs.nixlore.dev>
References: <118306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118306#issuecomment-812493369
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118306` at d602c233 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnomeExtensions.topicons-plus

  2 suggestions:

- warning: unused-argument

Unused argument: `gnome3`.
Near pkgs/desktops/gnome-3/extensions/topicons-plus/default.nix:1:39:
```
  |
1 | { lib, stdenv, fetchFromGitHub, glib, gnome3, gettext }:
  |                                       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/extensions/topicons-plus/default.nix:24:5:
```
   |
24 |     license = licenses.gpl2;
   |     ^
```
