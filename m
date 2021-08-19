From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 10.2.1 -> 10.3.1
Date: Thu, 19 Aug 2021 17:11:20 +0000
Message-ID: <134806.rc692330187@nixpkgs.nixlore.dev>
In-Reply-To: <134806.patch.b4e24e298c52@nixpkgs.nixlore.dev>
References: <134806@nixpkgs.nixlore.dev> <134806.patch.b4e24e298c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134806#discussion_r692330187
X-GitHub-Login: SuperSandro2000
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

Can we use python3 in the meanwhile?
