From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymol: 2.3.0 -> 2.5.0
Date: Wed, 18 Aug 2021 22:05:19 +0000
Message-ID: <134720.rc691636092@nixpkgs.nixlore.dev>
In-Reply-To: <134720.patch.8992ae0cff94@nixpkgs.nixlore.dev>
References: <134720@nixpkgs.nixlore.dev> <134720.patch.8992ae0cff94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134720#discussion_r691636092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/pymol/default.nix b/pkgs/applications/science/chemistry/pymol/default.nix
> @@ -20,15 +20,15 @@ let
> [...]
>      repo = "pymol-open-source";
>      rev = "v${version}";
> -    sha256 = "175cqi6gfmvv49i3ws19254m7ljs53fy6y82fm1ywshq2h2c93jh";
> +    sha256 = "sha256-JdsgcVF1w1xFPZxVcyS+GcWg4a1Bd4SvxFOuSdlz9SM=";
>    };
>  
> -  buildInputs = [ python3Packages.numpy glew glm freeglut libpng libxml2 tk freetype msgpack ];
> +  buildInputs = [ python3Packages.numpy glew glm freeglut libpng libxml2 tk freetype msgpack netcdf pkg-config ];

pkg-config goes into nativeBuildInputs.
