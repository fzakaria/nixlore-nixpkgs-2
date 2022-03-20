From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropad: init at 3.30.6
Date: Sun, 20 Mar 2022 18:00:46 +0000
Message-ID: <164937.rc830652312@nixpkgs.nixlore.dev>
In-Reply-To: <164937.patch.6d6dfc8fdf04@nixpkgs.nixlore.dev>
References: <164937@nixpkgs.nixlore.dev> <164937.patch.6d6dfc8fdf04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164937#discussion_r830652312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/micropad/default.nix b/pkgs/applications/office/micropad/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  fetchFromGitHub,
> +  fetchzip,
> +  makeWrapper,
> +  makeDesktopItem,
> +  mkYarnPackage,
> +  electron,
> +  desktopToDarwinBundle,
> +}: let

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, fetchzip
, makeWrapper
, makeDesktopItem
, mkYarnPackage
, electron
, desktopToDarwinBundle
}:
let
```
