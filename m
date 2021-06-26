From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlnj: fix x86_64-darwin build
Date: Sat, 26 Jun 2021 16:05:02 +0000
Message-ID: <128204.rc659184388@nixpkgs.nixlore.dev>
In-Reply-To: <128204.rc659177324@nixpkgs.nixlore.dev>
References: <128204@nixpkgs.nixlore.dev> <128204.rc659177324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128204#discussion_r659184388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
> @@ -1,11 +1,9 @@
> -{ lib, stdenv, fetchurl }:
> +{ lib, stdenv, fetchurl, pkgs }:

Neither pkgs or darwin is allowed as an input.
