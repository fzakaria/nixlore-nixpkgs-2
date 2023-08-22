From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: 22.01 -> 23.01
Date: Tue, 22 Aug 2023 03:28:28 +0000
Message-ID: <249665.rc1300862969@nixpkgs.nixlore.dev>
In-Reply-To: <249665.rc1300608781@nixpkgs.nixlore.dev>
References: <249665@nixpkgs.nixlore.dev> <249665.rc1300608781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249665#discussion_r1300862969
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -54,10 +54,9 @@ stdenv.mkDerivation rec {
>    sourceRoot = ".";
>  
>    patches = [
> -    ./fix-build-on-darwin.patch
>      ./fix-cross-mingw-build.patch
> +    ./fix-empty-expr-stmt.patch

Not sure how you ran `nixpkgs-hammering`, as it's broken with `finalAttrs` and known as such for over a year (jtojnar/nixpkgs-hammering#131). Anyway comment added

Commits have also been split as requested
