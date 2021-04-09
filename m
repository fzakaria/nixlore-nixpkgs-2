From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wdisplays: 1.0 -> 2021-04-03
Date: Fri, 09 Apr 2021 10:31:43 +0000
Message-ID: <118892.rc610521609@nixpkgs.nixlore.dev>
In-Reply-To: <118892.patch.569a030d2817@nixpkgs.nixlore.dev>
References: <118892@nixpkgs.nixlore.dev> <118892.patch.569a030d2817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118892#discussion_r610521609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wdisplays/default.nix b/pkgs/tools/graphics/wdisplays/default.nix
> @@ -1,36 +1,25 @@
> [...]
> -}:
> +{ lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, gtk3, epoxy, wayland, wrapGAppsHook }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "wdisplays";
> -  version = "1.0";
> +  pname = "wdisplays-unstable";
> +  version = "2021-04-03";

```suggestion
  pname = "wdisplays";
  version = "unstable-2021-04-03";
```
there is only one wdisplays in nixpkgs.
