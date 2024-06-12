From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancy-motd: unstable-2022-06-06 -> unstable-2022-11-08
Date: Wed, 12 Jun 2024 20:42:19 +0000
Message-ID: <185611.rc1637060371@nixpkgs.nixlore.dev>
In-Reply-To: <185611.patch.4fd5da3781ed@nixpkgs.nixlore.dev>
References: <185611@nixpkgs.nixlore.dev> <185611.patch.4fd5da3781ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185611#discussion_r1637060371
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/fancy-motd/default.nix b/pkgs/tools/system/fancy-motd/default.nix
> @@ -1,21 +1,21 @@
> -{ stdenv, lib, fetchFromGitHub, bc, curl, figlet, fortune, gawk, iproute2, procps }:
> +{ stdenv, lib, fetchFromGitHub, bc, curl, figlet, fortune, gawk, iproute2, lm_sensors, procps }:
>  
>  stdenv.mkDerivation rec {
>    pname = "fancy-motd";
> -  version = "unstable-2022-06-06";
> +  version = "unstable-2022-11-08";

Could you adapt the new version scheme for derivations based on unreleased sources? See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
