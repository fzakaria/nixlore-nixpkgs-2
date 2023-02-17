From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 18:39:29 +0000
Message-ID: <213871.rc1110198678@nixpkgs.nixlore.dev>
In-Reply-To: <213871.patch.a05928d7fed8@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.patch.a05928d7fed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110198678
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

Why do we import nixpkgs here?
