From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Sun, 28 Mar 2021 22:26:27 +0000
Message-ID: <117881.rc602941975@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc602938319@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc602938319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r602941975
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/stable.nix b/pkgs/development/compilers/julia/stable.nix
> @@ -129,6 +123,8 @@ stdenv.mkDerivation rec {
>      export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}
>    '';
>  
> +  enableParallelBuilding = true;

Despite `dontUseCMakeConfigure`? Isn't that a bug, and even if not, do we want to rely on it?
