From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shattered-pixel-dungeon: 0.8.1a -> 0.8.2, add test
Date: Sun, 09 Aug 2020 22:08:52 +0000
Message-ID: <95007.rc467634439@nixpkgs.nixlore.dev>
In-Reply-To: <95007.rc467606467@nixpkgs.nixlore.dev>
References: <95007@nixpkgs.nixlore.dev> <95007.rc467606467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95007#discussion_r467634439
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/shattered-pixel-dungeon.nix b/nixos/tests/shattered-pixel-dungeon.nix
> @@ -0,0 +1,29 @@
> +import ./make-test-python.nix ({ pkgs, ... }: {
> +  name = "shattered-pixel-dungeon";
> +  meta = with pkgs.stdenv.lib.maintainers; {

oops, right. fixed.
