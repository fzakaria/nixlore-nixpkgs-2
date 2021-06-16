From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:04:38 +0000
Message-ID: <126993.rc652835876@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.c1416deae1c0@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.c1416deae1c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652835876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/postiats-utilities/default.nix b/pkgs/development/tools/postiats-utilities/default.nix
> @@ -1,9 +1,10 @@
>  { lib, stdenv, fetchurl, python3, python3Packages }:
>  
> -stdenv.mkDerivation {
> -  name = "postiats-utilities-2.0.1";
> +stdenv.mkDerivation rec {
> +  pname = "postiats-utilities";
> +  version = "2.0.1";
>    src = fetchurl {

This should use fetchFromGitHub.
