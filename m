From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Wed, 21 Sep 2022 20:41:25 +0000
Message-ID: <185825.rc976967109@nixpkgs.nixlore.dev>
In-Reply-To: <185825.rc975398242@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.rc975398242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r976967109
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,98 @@
> +{ lib
> +, stdenv
> +, pkgs
> +, fetchsvn
> +, runCommand
> +, pkgName ? "fteqw"

@SuperSandro2000 I feel like that would make the package a lot less readable, but if you feel it's worth it to be able to define buildFlags, buildInputs, nativeBuildInputs, postFixup, and meta.description elsewhere and have a more common shared derivation, then I will certainly try!
