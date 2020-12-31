From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] msbuild / omnisharp-roslyn updates
Date: Thu, 31 Dec 2020 14:05:01 +0000
Message-ID: <107977.rc550489815@nixpkgs.nixlore.dev>
In-Reply-To: <107977.rc550421873@nixpkgs.nixlore.dev>
References: <107977@nixpkgs.nixlore.dev> <107977.rc550421873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107977#discussion_r550489815
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/msbuild/default.nix b/pkgs/development/tools/build-managers/msbuild/default.nix
> @@ -33,13 +33,19 @@ stdenv.mkDerivation rec {
>    ];
>  
>    # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=msbuild
> -  phases = ["unpackPhase" "buildPhase" "installPhase" "installCheckPhase"];
> +  phases = ["unpackPhase" "patchPhase" "buildPhase" "installPhase" "installCheckPhase"];

It seems to be fine without it, so I removed it in its own commit.
