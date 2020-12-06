From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sun, 06 Dec 2020 22:03:32 +0000
Message-ID: <105846.rc537133620@nixpkgs.nixlore.dev>
In-Reply-To: <105846.patch.6e72d500c21e@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev> <105846.patch.6e72d500c21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#discussion_r537133620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpod/default.nix b/pkgs/development/libraries/libgpod/default.nix
> @@ -1,5 +1,5 @@
> -{ stdenv, lib, fetchurl, gettext, perlPackages, intltool, pkgconfig, glib,
> -  libxml2, sqlite, zlib, sg3_utils, gdk-pixbuf, taglib,
> +{ stdenv, lib, fetchurl, perlPackages, intltool, autoreconfHook,
> +  pkgconfig, glib, libxml2, sqlite, zlib, sg3_utils, gdk-pixbuf, taglib,

```suggestion
  pkg-config, glib, libxml2, sqlite, zlib, sg3_utils, gdk-pixbuf, taglib,
```
