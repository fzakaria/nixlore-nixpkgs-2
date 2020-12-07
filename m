From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zile: 2.4.14 -> 2.6.0.90
Date: Mon, 07 Dec 2020 15:35:03 +0000
Message-ID: <106139.rc537601701@nixpkgs.nixlore.dev>
In-Reply-To: <106139.patch.6a94d50d46c4@nixpkgs.nixlore.dev>
References: <106139@nixpkgs.nixlore.dev> <106139.patch.6a94d50d46c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106139#discussion_r537601701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/zile/default.nix b/pkgs/applications/editors/zile/default.nix
> @@ -1,14 +1,14 @@
> -{ fetchurl, stdenv, pkgconfig, ncurses, boehmgc, perl, help2man }:
> +{ fetchurl, stdenv, glib, libgee, pkgconfig, ncurses, boehmgc, perl, help2man, vala }:

```suggestion
{ fetchurl, stdenv, glib, libgee, pkg-config, ncurses, boehmgc, perl, help2man, vala }:
```
