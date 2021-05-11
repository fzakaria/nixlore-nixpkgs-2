From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_python: fix darwin build
Date: Tue, 11 May 2021 15:26:32 +0000
Message-ID: <122572.rc630282053@nixpkgs.nixlore.dev>
In-Reply-To: <122572.patch.34d988e673ac@nixpkgs.nixlore.dev>
References: <122572@nixpkgs.nixlore.dev> <122572.patch.34d988e673ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122572#discussion_r630282053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_python/default.nix b/pkgs/servers/http/apache-modules/mod_python/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, apacheHttpd, python2 }:
> +{ lib, stdenv, fetchurl, apacheHttpd, python2, libintl }:
>  
>  stdenv.mkDerivation rec {
>    name = "mod_python-3.5.0";

Could be split into pname + verison.
