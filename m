From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.12 -> 1.2.13
Date: Mon, 17 Oct 2022 08:15:13 +0000
Message-ID: <196167.rc996742369@nixpkgs.nixlore.dev>
In-Reply-To: <196167.rc996737918@nixpkgs.nixlore.dev>
References: <196167@nixpkgs.nixlore.dev> <196167.rc996737918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196167#discussion_r996742369
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -23,14 +23,14 @@ assert splitStaticOutput -> static;
> [...]
>  stdenv.mkDerivation (rec {
>    pname = "zlib";
> -  version = "1.2.12";
> +  version = "1.2.13";
>  
>    src = fetchurl {
>      urls =
>        [ "https://www.zlib.net/fossils/zlib-${version}.tar.gz"  # stable archive path

It's why the "stable archive path" comment is there.
