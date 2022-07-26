From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: add possibility to choose wine version
Date: Tue, 26 Jul 2022 15:56:22 +0000
Message-ID: <182850.rc930141430@nixpkgs.nixlore.dev>
In-Reply-To: <182850.patch.10df9d2ab806@nixpkgs.nixlore.dev>
References: <182850@nixpkgs.nixlore.dev> <182850.patch.10df9d2ab806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182850#discussion_r930141430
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

Please move this to top-level
