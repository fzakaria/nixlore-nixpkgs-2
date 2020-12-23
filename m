From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: add `jackSession` option
Date: Wed, 23 Dec 2020 15:14:24 +0000
Message-ID: <105382.rc548006321@nixpkgs.nixlore.dev>
In-Reply-To: <105382.patch.c25347d89ef5@nixpkgs.nixlore.dev>
References: <105382@nixpkgs.nixlore.dev> <105382.patch.c25347d89ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105382#discussion_r548006321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/qjackctl/default.nix b/pkgs/applications/audio/qjackctl/default.nix
> @@ -1,4 +1,8 @@
> -{ stdenv, mkDerivation, fetchurl, pkgconfig, alsaLib, libjack2, dbus, qtbase, qttools, qtx11extras }:
> +{ stdenv, mkDerivation, fetchurl
> +, pkgconfig, alsaLib, libjack2, dbus, qtbase, qttools, qtx11extras

```suggestion
, pkg-config, alsaLib, libjack2, dbus, qtbase, qttools, qtx11extras
```
