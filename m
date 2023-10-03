From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpx-viewer:_0.4.0_=E2=86=92_0.5.0?=
Date: Tue, 03 Oct 2023 17:21:22 +0000
Message-ID: <256727.rc1344469958@nixpkgs.nixlore.dev>
In-Reply-To: <256727.patch.0de039ceeefd@nixpkgs.nixlore.dev>
References: <256727@nixpkgs.nixlore.dev> <256727.patch.0de039ceeefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256727#discussion_r1344469958
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpx-viewer/default.nix b/pkgs/applications/misc/gpx-viewer/default.nix
> @@ -1,31 +1,45 @@
> -{ lib, stdenv, fetchurl, intltool, libxml2, pkg-config, gnome, libchamplain, gdl, wrapGAppsHook }:
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, libxml2, meson, ninja, vala, pkg-config, gnome, libchamplain, gdl, wrapGAppsHook }:

Can we turn this into one argument per line?
