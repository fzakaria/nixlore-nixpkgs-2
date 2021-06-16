From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:05:22 +0000
Message-ID: <126993.rc652836485@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.567fb837599f@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.567fb837599f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652836485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yajl/default.nix b/pkgs/development/libraries/yajl/default.nix
> @@ -1,11 +1,12 @@
>  { lib, stdenv, fetchurl, cmake }:
>  
>  stdenv.mkDerivation rec {
> -  name = "yajl-2.1.0";
> +  pname = "yajl";
> +  version = "2.1.0";
>  
>    src = fetchurl {

This should be fetchFromGitHub.
