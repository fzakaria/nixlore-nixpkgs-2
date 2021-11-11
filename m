From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpm: fix static build
Date: Thu, 11 Nov 2021 13:31:45 +0000
Message-ID: <144909.rc747501252@nixpkgs.nixlore.dev>
In-Reply-To: <144909.patch.fc3db96f2bc2@nixpkgs.nixlore.dev>
References: <144909@nixpkgs.nixlore.dev> <144909.patch.fc3db96f2bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144909#discussion_r747501252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
> @@ -1,16 +1,18 @@
> -{ lib, stdenv, fetchurl, automake, autoconf, libtool, flex, bison, texinfo, fetchpatch
> +{ lib, stdenv, fetchFromGitHub, automake, autoconf, libtool, flex, bison, texinfo, fetchpatch, pkgsStatic
>  
>  # Optional Dependencies
>  , ncurses ? null

```suggestion
, withNcurses ? true, ncurses
```
