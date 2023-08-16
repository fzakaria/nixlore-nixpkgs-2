From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-panel: 0.7.17 -> 0.9.11
Date: Wed, 16 Aug 2023 06:13:29 +0000
Message-ID: <249470.rc1295422010@nixpkgs.nixlore.dev>
In-Reply-To: <249470.patch.467c723b66ea@nixpkgs.nixlore.dev>
References: <249470@nixpkgs.nixlore.dev> <249470.patch.467c723b66ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249470#discussion_r1295422010
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-panel/default.nix b/pkgs/applications/misc/nwg-panel/default.nix
> @@ -10,17 +10,18 @@
>  , pamixer          # pamixer
>  , pulseaudio       # pactl
>  , libdbusmenu-gtk3 # tray
> +, playerctl
>  }:
>  
>  python3Packages.buildPythonApplication rec {

~~please use `finalAttrs` idiom instead of `rec` to allow proper overriding (see https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes)~~

unavailable for python, please ignore.
