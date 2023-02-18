From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Sat, 18 Feb 2023 18:52:52 +0000
Message-ID: <213871.rc1111082895@nixpkgs.nixlore.dev>
In-Reply-To: <213871.rc1110198678@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.rc1110198678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1111082895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/test-suite.nix b/pkgs/development/mobile/androidenv/test-suite.nix
> @@ -1,16 +1,20 @@
> -{ stdenv, callPackage }:
> +{}:
>  let
> -  examples-shell = callPackage ./examples/shell.nix {};
> +  pkgs = import ../../../.. {};

We can't use callPackage to inherit the already evaluated packages?
