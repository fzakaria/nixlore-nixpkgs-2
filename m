From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools: add pbzx and tbd tools on x86_64-darwin
Date: Wed, 20 Jul 2022 13:08:01 +0000
Message-ID: <181550.rc925585362@nixpkgs.nixlore.dev>
In-Reply-To: <181550.rc923268704@nixpkgs.nixlore.dev>
References: <181550@nixpkgs.nixlore.dev> <181550.rc923268704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181550#discussion_r925585362
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -105,16 +105,16 @@ in rec {
>        mkdir $out/include
>        cp -rd ${llvmPackages.libcxx.dev}/include/c++     $out/include
>  
> -      ${lib.optionalString targetPlatform.isAarch64 ''
> -        # copy .tbd assembly utils

Ok, then as long as this happens soon-ish, we can forego adding print-reexports to the bootstrap-tools. 👍
