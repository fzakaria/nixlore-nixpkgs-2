From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0verkill: fix darwin build
Date: Wed, 12 May 2021 17:02:12 +0000
Message-ID: <122657.rc631231344@nixpkgs.nixlore.dev>
In-Reply-To: <122657.rc631204773@nixpkgs.nixlore.dev>
References: <122657@nixpkgs.nixlore.dev> <122657.rc631204773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122657#discussion_r631231344
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0verkill/default.nix b/pkgs/games/0verkill/default.nix
> @@ -5,6 +5,7 @@
>  , xorgproto
>  , libX11
>  , libXpm
> +, gcc
>  }:
>  
>  stdenv.mkDerivation rec {

Neat, I didn't know about `gccStdenv`, thanks!
