From: "rskew" <rskew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiProlog: fix and document pack install
Date: Fri, 19 Mar 2021 06:20:07 +0000
Message-ID: <115381.rc597431557@nixpkgs.nixlore.dev>
In-Reply-To: <115381.rc589251233@nixpkgs.nixlore.dev>
References: <115381@nixpkgs.nixlore.dev> <115381.rc589251233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115381#discussion_r597431557
X-GitHub-Login: rskew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
> @@ -4,7 +4,32 @@
>  , cmake, libyaml, Security
>  , libjpeg, libX11, libXext, libXft, libXinerama
>  , extraLibraries ? [ jdk unixODBC libXpm libSM libXt freetype fontconfig ]
> -, extraPacks     ? []
> +# Packs must be installed from a local directory during the build, with dependencies

@SuperSandro2000 is there a preferred method I can aim for? I'm open to ideas.
