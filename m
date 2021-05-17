From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: fix darwin build
Date: Mon, 17 May 2021 05:34:45 +0000
Message-ID: <123226.rc633232262@nixpkgs.nixlore.dev>
In-Reply-To: <123226.rc633161031@nixpkgs.nixlore.dev>
References: <123226@nixpkgs.nixlore.dev> <123226.rc633161031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123226#discussion_r633232262
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ldgallery/viewer/default.nix b/pkgs/tools/graphics/ldgallery/viewer/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, pkgs, nodejs-12_x, pandoc }:
> +{ lib, stdenv, fetchFromGitHub, pkgs, nodejs-12_x, pandoc, darwin }:
>  
>  with lib;

It's also used at [line 33], not only [27], so that justifies the `with` a bit more :)

[line 33]: https://github.com/NixOS/nixpkgs/blob/a7d50d085a192921fef4d542affe53b088d339a6/pkgs/tools/graphics/ldgallery/viewer/default.nix#L33 
[27]: https://github.com/NixOS/nixpkgs/pull/123226/files#diff-40eb1f240d6bc8cee5c65cb249f6eb9289080c770de27cbecbc1e7f224ac40f7R27
