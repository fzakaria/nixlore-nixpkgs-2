From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fpm2: 0.79 -> 0.90
Date: Fri, 17 Jun 2022 20:33:09 +0000
Message-ID: <177287.rc900485835@nixpkgs.nixlore.dev>
In-Reply-To: <177287.rc900476148@nixpkgs.nixlore.dev>
References: <177287@nixpkgs.nixlore.dev> <177287.rc900476148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177287#discussion_r900485835
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fpm2/default.nix b/pkgs/tools/security/fpm2/default.nix
> @@ -1,20 +1,20 @@
> -{ lib, stdenv, fetchurl, pkg-config, gnupg, gtk2
> -, libxml2, intltool
> +{ lib, stdenv, fetchurl, pkg-config, gnupg, gtk3
> +, libxml2, intltool, nettle
>  }:
>  
>  with lib;

WDYT of https://github.com/NixOS/nixpkgs/pull/177287/commits/d82e1663c7e4d3beea77d3d98ba8defa2f937caa ?
