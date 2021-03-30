From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] crystal: init at 1.0.0
Date: Tue, 30 Mar 2021 08:49:21 +0000
Message-ID: <118019.rc603905059@nixpkgs.nixlore.dev>
In-Reply-To: <118019.patch.fd7817d64b01@nixpkgs.nixlore.dev>
References: <118019@nixpkgs.nixlore.dev> <118019.patch.fd7817d64b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118019#discussion_r603905059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mint/default.nix b/pkgs/development/compilers/mint/default.nix
> @@ -1,15 +1,18 @@
> -{ lib, fetchFromGitHub, crystal_0_33, openssl }:
> +{ lib, fetchFromGitHub, crystal_0_36, openssl }:
>  
> -let crystal = crystal_0_33;
> -in crystal.buildCrystalPackage rec {
> -  version = "0.9.0";
> +let
> +  crystal = crystal_0_36;

crystal should be overwritten in top-level.
