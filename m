From: "iagocq" <iagocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: add support for platforms other than x86_64-linux
Date: Sat, 22 May 2021 14:46:59 +0000
Message-ID: <124026.rc637412440@nixpkgs.nixlore.dev>
In-Reply-To: <124026.rc637411834@nixpkgs.nixlore.dev>
References: <124026@nixpkgs.nixlore.dev> <124026.rc637411834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124026#discussion_r637412440
X-GitHub-Login: iagocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adguardhome/default.nix b/pkgs/servers/adguardhome/default.nix
> @@ -1,13 +1,10 @@
> -{ lib, stdenv, fetchurl }:
> +{ lib, stdenv, fetchurl, system ? stdenv.targetPlatform }:
>  
>  stdenv.mkDerivation rec {
> -  name = "adguardhome";
> -  version = "0.105.2";
> +  pname = "adguardhome";
> +  version = "v0.106.3";

Oh I missed that when committing, sorry
