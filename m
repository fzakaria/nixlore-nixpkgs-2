From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Sun, 19 Feb 2023 16:48:46 +0000
Message-ID: <213871.rc1111276803@nixpkgs.nixlore.dev>
In-Reply-To: <213871.rc1110198678@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.rc1110198678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1111276803
X-GitHub-Login: hadilq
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

done in [e6ecb9f](https://github.com/NixOS/nixpkgs/pull/213871/commits/e6ecb9f2c97dc68d379c600c91bf0d25bbc2d881). Let me know if it's okay so I squash my commits.
