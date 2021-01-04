From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wargus: init at 2.4.3
Date: Mon, 04 Jan 2021 20:39:08 +0000
Message-ID: <98665.rc551555856@nixpkgs.nixlore.dev>
In-Reply-To: <98665.rc550861104@nixpkgs.nixlore.dev>
References: <98665@nixpkgs.nixlore.dev> <98665.rc550861104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98665#discussion_r551555856
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wargus/default.nix b/pkgs/games/wargus/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, callPackage, fetchFromGitHub
> +, cmake, pkgconfig, makeWrapper
> +, zlib, bzip2, libpng
> +, dialog, python, cdparanoia
> +}:
> +
> +let
> +  stratagus = callPackage ./stratagus.nix {};

I'm not sure either. Counter argument: many games reside with their engine packages in `pkgs/games/*/`
