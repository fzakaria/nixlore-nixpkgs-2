From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meta.pkgConfigModules: Init convention
Date: Fri, 03 Feb 2023 09:53:23 +0000
Message-ID: <214304.rc1095598753@nixpkgs.nixlore.dev>
In-Reply-To: <214304.patch.6e4a1b18d995@nixpkgs.nixlore.dev>
References: <214304@nixpkgs.nixlore.dev> <214304.patch.6e4a1b18d995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214304#discussion_r1095598753
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -21,7 +22,7 @@ assert shared || static;
>  
>  assert splitStaticOutput -> static;
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {

This needs
 - https://github.com/NixOS/nixpkgs/pull/214340
 
 (couldn't push to your branch)
