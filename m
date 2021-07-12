From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: 0.13.0 -> unstable-2021-07-10
Date: Mon, 12 Jul 2021 05:51:40 +0000
Message-ID: <129956.rc667641770@nixpkgs.nixlore.dev>
In-Reply-To: <129956.patch.3dd2dcae4387@nixpkgs.nixlore.dev>
References: <129956@nixpkgs.nixlore.dev> <129956.patch.3dd2dcae4387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129956#discussion_r667641770
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zola/default.nix b/pkgs/applications/misc/zola/default.nix
> @@ -1,37 +1,37 @@
> -{ lib, stdenv, fetchFromGitHub, rustPlatform, cmake, pkg-config, openssl, oniguruma, CoreServices }:
> +{ lib, stdenv, fetchFromGitHub, rustPlatform, cmake, pkg-config, openssl, oniguruma, CoreServices, installShellFiles }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "zola";
> -  version = "0.13.0";
> +  version = "unstable-10-07-2021";

-> unstable-2021-07-10
