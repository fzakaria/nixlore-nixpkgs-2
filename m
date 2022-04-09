From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: fix build
Date: Sat, 09 Apr 2022 12:08:00 +0000
Message-ID: <167973.rc846623844@nixpkgs.nixlore.dev>
In-Reply-To: <167973.rc846615113@nixpkgs.nixlore.dev>
References: <167973@nixpkgs.nixlore.dev> <167973.rc846615113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167973#discussion_r846623844
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -296550,7 +296549,7 @@ self: {
>         platforms = [
>           "aarch64-darwin" "i686-linux" "x86_64-darwin" "x86_64-linux"
>         ];
> -     }) {inherit (pkgs) xgboost;};
> +     }) {xgboost = null;};

Done.
