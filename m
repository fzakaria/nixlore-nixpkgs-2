From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Mon, 15 Aug 2022 07:55:21 +0000
Message-ID: <186697.rc945500360@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc945437432@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc945437432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r945500360
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,55 @@
> +{ callPackage
> +, lib
> +, pandoc
> +, esbuild
> +, deno
> +, stdenv
> +, fetchurl
> +, nixos

Solved in  https://github.com/NixOS/nixpkgs/pull/186697/commits/5559d73af573b80289cd5b3694820613672675bd
