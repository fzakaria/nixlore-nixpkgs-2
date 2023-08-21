From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: 22.01 -> 23.01
Date: Mon, 21 Aug 2023 20:23:19 +0000
Message-ID: <249665.rc1300608781@nixpkgs.nixlore.dev>
In-Reply-To: <249665.patch.f0cd6223f7bb@nixpkgs.nixlore.dev>
References: <249665@nixpkgs.nixlore.dev> <249665.patch.f0cd6223f7bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249665#discussion_r1300608781
X-GitHub-Login: drupol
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

Could you please add some comments on the reason why this patch is needed ? It is a patch that we can upstream ? When should we remove it?

More info: https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-patch-comment.md
