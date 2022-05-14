From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Sat, 14 May 2022 14:31:04 +0000
Message-ID: <172749.rc872986404@nixpkgs.nixlore.dev>
In-Reply-To: <172749.rc872475019@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev> <172749.rc872475019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#discussion_r872986404
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchurl, readline
>  , compat ? false
>  , callPackage
> -, makeWrapper
> +, makeBinaryWrapper

Just for reference: On regular Linux systems it is installed to `/usr/lib/libtexpdf.so` when following the usual autotools `./configure --prefix=/usr && make install`.
