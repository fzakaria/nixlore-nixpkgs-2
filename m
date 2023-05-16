From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Tue, 16 May 2023 19:05:13 +0000
Message-ID: <215561.rc1195583543@nixpkgs.nixlore.dev>
In-Reply-To: <215561.patch.d2897cfde88f@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.patch.d2897cfde88f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1195583543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37862,18 +37862,16 @@ with pkgs;
> [...]
> -  faust2lv2 = callPackage ../applications/audio/faust/faust2lv2.nix { };
> +  faust2lv2 = libsForQt5.callPackage ../applications/audio/faust/faust2lv2.nix { };
>  
>    faustlive = callPackage ../applications/audio/faust/faustlive.nix { };
>  
>    faustPhysicalModeling = callPackage ../applications/audio/faustPhysicalModeling  { };
>  
> -  faustStk = callPackage ../applications/audio/faustStk  { };

This is missing an entry in aliases.nix
