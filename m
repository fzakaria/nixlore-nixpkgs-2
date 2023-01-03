From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: unstable-2022-08-23 -> 0.2.0
Date: Tue, 03 Jan 2023 04:30:38 +0000
Message-ID: <207094.rc1060272366@nixpkgs.nixlore.dev>
In-Reply-To: <207094.patch.16efa19a43eb@nixpkgs.nixlore.dev>
References: <207094@nixpkgs.nixlore.dev> <207094.patch.16efa19a43eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207094#discussion_r1060272366
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-cursors/default.nix b/pkgs/data/icons/catppuccin-cursors/default.nix
> @@ -15,41 +13,27 @@ let
> [...]
> -
> -  # Make inkscape stop warning about being unable to create profile directory
> -  preBuild = ''
> -    export HOME="$NIX_BUILD_ROOT"
> -  '';
> -
>    installPhase = ''
>      runHook preInstall

```suggestion
    runHook preInstall

```
Probably just nitpicking at this point
