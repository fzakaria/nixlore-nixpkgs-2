From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 22 Mar 2023 20:10:06 +0000
Message-ID: <218870.rc1145355749@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1144394593@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1144394593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1145355749
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/abcl/default.nix b/pkgs/development/compilers/abcl/default.nix
> @@ -1,4 +1,4 @@
> -{lib, stdenv, fetchurl, ant, jre, jdk}:
> +{lib, stdenv, fetchurl, ant, jre, jdk, ...}:

leftover - rolled it back [c2d2e82](https://github.com/NixOS/nixpkgs/pull/218870/commits/c2d2e8272acad408deb0c66a7b03d67b9f602dfe)
