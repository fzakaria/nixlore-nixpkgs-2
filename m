From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msitools: 0.98 -> 0.99
Date: Sun, 21 Feb 2021 18:43:55 +0000
Message-ID: <113905.rc579847790@nixpkgs.nixlore.dev>
In-Reply-To: <113905.patch.907768d92c40@nixpkgs.nixlore.dev>
References: <113905@nixpkgs.nixlore.dev> <113905.patch.907768d92c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113905#discussion_r579847790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/msitools/default.nix b/pkgs/development/tools/misc/msitools/default.nix
> @@ -1,16 +1,16 @@
> -{ lib, stdenv, fetchurl, intltool, glib, pkg-config, libgsf, libuuid, gcab, bzip2, gnome3 }:
> +{ lib, stdenv, fetchurl, bison, intltool, glib, meson, ninja, pkgconfig, libgsf, gcab, bzip2, gnome3 }:

```suggestion
{ lib, stdenv, fetchurl, bison, intltool, glib, meson, ninja, pkg-config, libgsf, gcab, bzip2, gnome3 }:
```
