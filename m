From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Wed, 16 Jun 2021 08:51:33 +0000
Message-ID: <113940.rc652486786@nixpkgs.nixlore.dev>
In-Reply-To: <113940.rc650425078@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.rc650425078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r652486786
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/go-ethereum.nix b/pkgs/applications/blockchains/go-ethereum.nix
> @@ -1,9 +1,10 @@
> -{ lib, stdenv, buildGoModule, fetchFromGitHub, libobjc, IOKit }:
> +{ lib, stdenv, buildGoModule, fetchFromGitHub, libobjc ? null, IOKit ? null }:

@SuperSandro2000 do i get it right: to use the git HEAD version of `go-ethereum` on my linux install, i need to mess with darwin stuff? that's rather unfortunate.

isn't there a way to get darwin completely out of the picture when we are not on darwin?
