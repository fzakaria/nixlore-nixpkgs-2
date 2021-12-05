From: "dwagenk" <dwagenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yasm: fix cross build
Date: Sun, 05 Dec 2021 09:49:27 +0000
Message-ID: <148647.rc762537115@nixpkgs.nixlore.dev>
In-Reply-To: <148647.rc762492404@nixpkgs.nixlore.dev>
References: <148647@nixpkgs.nixlore.dev> <148647.rc762492404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148647#discussion_r762537115
X-GitHub-Login: dwagenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yasm/default.nix b/pkgs/development/compilers/yasm/default.nix
> @@ -15,4 +15,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd2;
>      platforms = platforms.unix;
>    };
> +
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];

done
