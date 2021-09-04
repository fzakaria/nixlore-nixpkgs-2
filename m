From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbear: expose optional scp support
Date: Sat, 04 Sep 2021 17:56:02 +0000
Message-ID: <136006.rc702311299@nixpkgs.nixlore.dev>
In-Reply-To: <136006.patch.cb49b9265913@nixpkgs.nixlore.dev>
References: <136006@nixpkgs.nixlore.dev> <136006.patch.cb49b9265913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136006#discussion_r702311299
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dropbear/default.nix b/pkgs/tools/networking/dropbear/default.nix
> @@ -1,8 +1,27 @@
> -{ stdenv, lib, fetchurl, glibc, zlib
> +{ stdenv
> +, lib
> +, fetchurl
> +, glibc
> +, zlib
>  , enableStatic ? stdenv.hostPlatform.isStatic

wouldn't it be a better idea to put this support into [`pkgs/top-level/static.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/static.nix)?
