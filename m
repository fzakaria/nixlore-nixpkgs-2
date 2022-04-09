From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: fix build
Date: Sat, 09 Apr 2022 10:33:42 +0000
Message-ID: <167973.rc846615113@nixpkgs.nixlore.dev>
In-Reply-To: <167973.patch.5e868ecb7fbc@nixpkgs.nixlore.dev>
References: <167973@nixpkgs.nixlore.dev> <167973.patch.5e868ecb7fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167973#discussion_r846615113
X-GitHub-Login: sternenseemann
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

What's up with this line? How did you regenerate this file?
