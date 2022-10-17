From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.12 -> 1.2.13
Date: Mon, 17 Oct 2022 08:11:29 +0000
Message-ID: <196167.rc996737918@nixpkgs.nixlore.dev>
In-Reply-To: <196167.patch.017b667099a9@nixpkgs.nixlore.dev>
References: <196167@nixpkgs.nixlore.dev> <196167.patch.017b667099a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196167#discussion_r996737918
X-GitHub-Login: Artturin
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

Arch fetches from https://github.com/archlinux/svntogit-packages/blob/2dfdf85b4155a2c94b01518d9de55c7263d92fe9/trunk/PKGBUILD#L13
