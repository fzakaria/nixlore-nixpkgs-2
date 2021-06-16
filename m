From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 15:55:30 +0000
Message-ID: <127003.rc652828207@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.bf884a789e87@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.bf884a789e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652828207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openspecfun/default.nix b/pkgs/development/libraries/science/math/openspecfun/default.nix
> @@ -1,9 +1,10 @@
>  { lib, stdenv, fetchurl, gfortran }:
>  
> -stdenv.mkDerivation {
> -  name = "openspecfun-0.5.3";
> +stdenv.mkDerivation rec {
> +  name = "openspecfun";
> +  version = "0.5.3";
>    src = fetchurl {

This should use fetchFromGitHub.
