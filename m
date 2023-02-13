From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 13 Feb 2023 08:20:26 +0000
Message-ID: <209870.rc1104124121@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1103829688@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1103829688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1104124121
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
> @@ -342,4 +352,13 @@ stdenv.mkDerivation ({
>  }
>  
>  // optionalAttrs (enableMultilib) { dontMoveLib64 = true; }
> -)
> +))
> +(callPackage ../common/external-bootstrap.nix {

#215156 is totally awesome, thank you so much.
