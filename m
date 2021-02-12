From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stockfish: darwin build support
Date: Fri, 12 Feb 2021 23:31:33 +0000
Message-ID: <112943.rc575573715@nixpkgs.nixlore.dev>
In-Reply-To: <112943.patch.d1b8249e55a7@nixpkgs.nixlore.dev>
References: <112943@nixpkgs.nixlore.dev> <112943.patch.d1b8249e55a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112943#discussion_r575573715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/stockfish/default.nix b/pkgs/games/stockfish/default.nix
> @@ -1,15 +1,22 @@
>  { lib, stdenv, fetchurl }:
>  
> -let arch = if stdenv.isx86_64 then "x86-64" else
> +with lib;

Generally using with lib over the entire file is not that nice to have.
