From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vassal: 3.3.2 -> 3.14.12
Date: Sun, 03 Jan 2021 17:41:47 +0000
Message-ID: <107897.rc551034144@nixpkgs.nixlore.dev>
In-Reply-To: <107897.rc550704841@nixpkgs.nixlore.dev>
References: <107897@nixpkgs.nixlore.dev> <107897.rc550704841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107897#discussion_r551034144
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vassal/default.nix b/pkgs/games/vassal/default.nix
> @@ -1,19 +1,21 @@
> -{ stdenv, fetchurl, jre, makeWrapper }:
> +{ stdenv, fetchzip, jre, makeWrapper }:
>  
>  stdenv.mkDerivation rec {
> -  name = "VASSAL-3.3.2";
> +  pname = "VASSAL";
> +  version = "3.4.12";
> +  name = "${pname}-${version}";

According to this: http://blog.ielliott.io/nix-docs/stdenv-mkDerivation.html

name is set to "${pname}-${version}"
