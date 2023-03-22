From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 22 Mar 2023 08:32:56 +0000
Message-ID: <218870.rc1144394593@nixpkgs.nixlore.dev>
In-Reply-To: <218870.patch.c2d2e8272aca@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.patch.c2d2e8272aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1144394593
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/abcl/default.nix b/pkgs/development/compilers/abcl/default.nix
> @@ -1,4 +1,4 @@
> -{lib, stdenv, fetchurl, ant, jre, jdk}:
> +{lib, stdenv, fetchurl, ant, jre, jdk, ...}:

Is this `...` useful for anything or just a leftover?
