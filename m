From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libisl: Make derivations generic, add 0.24
Date: Sat, 20 Nov 2021 09:18:15 +0000
Message-ID: <146693.rc753654773@nixpkgs.nixlore.dev>
In-Reply-To: <146693@nixpkgs.nixlore.dev>
References: <146693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146693#discussion_r753654773
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/isl/0.24.nix b/pkgs/development/libraries/isl/0.24.nix
> @@ -0,0 +1,16 @@
> +{ callPackage, lib, stdenv, fetchurl, gmp }:

I think this file needs to be named 0.24.0.nix
