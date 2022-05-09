From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmerfem: make elmerfem-9.0 run properly
Date: Mon, 09 May 2022 00:02:04 +0000
Message-ID: <170792.rc867559455@nixpkgs.nixlore.dev>
In-Reply-To: <170792.rc867558507@nixpkgs.nixlore.dev>
References: <170792@nixpkgs.nixlore.dev> <170792.rc867558507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170792#discussion_r867559455
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/elmerfem/default.nix b/pkgs/applications/science/physics/elmerfem/default.nix
> @@ -13,19 +13,45 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ cmake gfortran pkg-config git ];
> -  buildInputs = [ mpi blas liblapack qt4 qwt6_qt4 ];
> +  nativeBuildInputs = [
> +    cmake
> +    gfortran
> +    pkg-config
> +    git

We probably don’t, looks like an oversight from when I originally wrote this.
