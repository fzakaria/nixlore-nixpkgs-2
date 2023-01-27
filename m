From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-201202w: init at 1.0.0
Date: Fri, 27 Jan 2023 01:14:28 +0000
Message-ID: <159393.rc1088494101@nixpkgs.nixlore.dev>
In-Reply-To: <159393.patch.259f921a9b98@nixpkgs.nixlore.dev>
References: <159393@nixpkgs.nixlore.dev> <159393.patch.259f921a9b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159393#discussion_r1088494101
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-201202w/default.nix b/pkgs/misc/drivers/epson-201202w/default.nix
> @@ -0,0 +1,74 @@
> +{ lib, stdenv, fetchurl, rpmextract, autoreconfHook, file, libjpeg, cups }:
> +
> +  stdenv.mkDerivation rec {
> +    version = "1.0.0";
> +    filterVersion = "1.0.0";
> +    pname = "epson-201202w";

these would traditionally be ordered like so:
```suggestion
    pname = "epson-201202w";
    version = "1.0.0";
    filterVersion = "1.0.0";
```
