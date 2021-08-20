From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 10.2.1 -> 10.3.1
Date: Fri, 20 Aug 2021 09:13:16 +0000
Message-ID: <134806.rc692796584@nixpkgs.nixlore.dev>
In-Reply-To: <134806.rc692330187@nixpkgs.nixlore.dev>
References: <134806@nixpkgs.nixlore.dev> <134806.rc692330187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134806#discussion_r692796584
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-arm-embedded/10/default.nix b/pkgs/development/compilers/gcc-arm-embedded/10/default.nix
> @@ -1,27 +1,27 @@
> -{ lib, stdenv
> +{ lib
> +, stdenv
>  , fetchurl
>  , ncurses5
>  , python27

Unfortunately no, the `arm-none-eabi-` binaries are still linked against `libpython2.7.so.1.0`
