From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pwntools + unicorn update
Date: Sun, 26 Jul 2020 18:30:16 +0000
Message-ID: <93927.rc460558773@nixpkgs.nixlore.dev>
In-Reply-To: <93927.rc460548715@nixpkgs.nixlore.dev>
References: <93927@nixpkgs.nixlore.dev> <93927.rc460548715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93927#discussion_r460558773
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unicorn-emu/default.nix b/pkgs/development/libraries/unicorn-emu/default.nix
> @@ -1,18 +1,25 @@
> -{ stdenv, fetchurl, pkgconfig, python }:
> +{ stdenv, fetchurl, pkgconfig, python, cmocka, hexdump, setuptools }:
>  
>  stdenv.mkDerivation rec {
>    pname = "unicorn-emulator";
> -  version = "1.0.1";
> +  version = "1.0.2-rc4";

That's ok with me, but if so then we need to downgrade pwntools instead. 

Their last final release was more than 3 years ago, and it feels like their release candidates are more like point releases for other software: https://github.com/unicorn-engine/unicorn/releases
