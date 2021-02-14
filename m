From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Sun, 14 Feb 2021 21:14:35 +0000
Message-ID: <113122.rc575865499@nixpkgs.nixlore.dev>
In-Reply-To: <113122.patch.067b39e3f905@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.patch.067b39e3f905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r575865499
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/default.nix b/pkgs/development/androidndk-pkgs/default.nix
> @@ -50,9 +50,7 @@
>        inherit lib;
>        inherit (buildPackages)
>          makeWrapper;
> -      inherit (pkgs)
> -        stdenv
> -        runCommand wrapBintoolsWith wrapCCWith;
> +      inherit pkgs;

Making the same change to the `18b` expressoin above will fix the ofborg error
