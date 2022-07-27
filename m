From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: add possibility to choose wine version
Date: Wed, 27 Jul 2022 20:18:49 +0000
Message-ID: <182850.rc931545677@nixpkgs.nixlore.dev>
In-Reply-To: <182850.rc930141430@nixpkgs.nixlore.dev>
References: <182850@nixpkgs.nixlore.dev> <182850.rc930141430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182850#discussion_r931545677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -7,6 +7,7 @@
>  , freetype, p7zip, gamemode, mangohud
>  , bottlesExtraLibraries ? pkgs: [ ] # extra packages to add to steam.run multiPkgs
>  , bottlesExtraPkgs ? pkgs: [ ] # extra packages to add to steam.run targetPkgs
> +, wineWow ? wineWowPackages.minimal

yes :)
