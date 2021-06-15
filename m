From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Tue, 15 Jun 2021 01:38:49 +0000
Message-ID: <113940.rc651384941@nixpkgs.nixlore.dev>
In-Reply-To: <113940.rc650425078@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.rc650425078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r651384941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/go-ethereum.nix b/pkgs/applications/blockchains/go-ethereum.nix
> @@ -1,9 +1,10 @@
> -{ lib, stdenv, buildGoModule, fetchFromGitHub, libobjc, IOKit }:
> +{ lib, stdenv, buildGoModule, fetchFromGitHub, libobjc ? null, IOKit ? null }:

You want to do something like https://github.com/NixOS/nixpkgs/blob/687c03a5d05cee0512ac1b9d8b9ce94e3d2f4f3a/pkgs/development/compilers/llvm/12/default.nix#L123-L126 in the callPackage of the package.
