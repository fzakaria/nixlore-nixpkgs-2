From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: 0.13.1 -> 0.15.2
Date: Wed, 23 Dec 2020 12:26:34 +0000
Message-ID: <107457.rc547934418@nixpkgs.nixlore.dev>
In-Reply-To: <107457.patch.5be624ae2aae@nixpkgs.nixlore.dev>
References: <107457@nixpkgs.nixlore.dev> <107457.patch.5be624ae2aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107457#discussion_r547934418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/umockdev/default.nix b/pkgs/development/libraries/umockdev/default.nix
> @@ -1,53 +1,70 @@
> -{ stdenv, fetchurl, fetchpatch, pkgconfig
> -, gobject-introspection, glib, systemd, libgudev, vala
> -, usbutils, which, python3 }:
> +{ stdenv
> +, docbook_xsl
> +, fetchurl
> +, fetchpatch

```suggestion
```
