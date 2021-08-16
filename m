From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel2200BGFirmware: less fixed-output derivation
Date: Mon, 16 Aug 2021 06:49:14 +0000
Message-ID: <134115.rc689277572@nixpkgs.nixlore.dev>
In-Reply-To: <134115.rc689064065@nixpkgs.nixlore.dev>
References: <134115@nixpkgs.nixlore.dev> <134115.rc689064065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134115#discussion_r689277572
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/intel2200BGFirmware/default.nix b/pkgs/os-specific/linux/firmware/intel2200BGFirmware/default.nix
> @@ -1,18 +1,28 @@
> -{ lib, fetchzip }:
> +{ stdenv
> +, lib
> +, fetchurl }:
>  
>  let version = "3.1"; in

Oops, indeed I intended to remove that line
