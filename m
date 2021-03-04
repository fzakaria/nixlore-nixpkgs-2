From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: 1.24.0 -> 1.25.1 update (fixes broken) ldc and enable dub to build with alternative D compilers #115028
Date: Thu, 04 Mar 2021 23:32:14 +0000
Message-ID: <115133.rc587908322@nixpkgs.nixlore.dev>
In-Reply-To: <115133.rc587898325@nixpkgs.nixlore.dev>
References: <115133@nixpkgs.nixlore.dev> <115133.rc587898325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115133#discussion_r587908322
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
> @@ -1,4 +1,6 @@
> -{ lib, stdenv, fetchFromGitHub, curl, dmd, libevent, rsync }:
> +{ lib, stdenv, fetchFromGitHub, curl, libevent, rsync, ldc ? null, dcompiler ? ldc }:

SuperSandro2000  will do, but you are welcome to take it, fix it and merge :-p ;-) :-)
thanks for your effort and patience all, i077 of course that means you in particular too  (hope it is not presumptuous to assume this is done eventually :)
