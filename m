From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Mon, 29 Mar 2021 12:12:12 +0000
Message-ID: <117881.rc603240661@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc602938319@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc602938319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r603240661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/stable.nix b/pkgs/development/compilers/julia/stable.nix
> @@ -129,6 +123,8 @@ stdenv.mkDerivation rec {
>      export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}
>    '';
>  
> +  enableParallelBuilding = true;

> Despite dontUseCMakeConfigure? 

Apparently not https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L125
