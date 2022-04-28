From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmerfem: make elmerfem-9.0 run properly
Date: Thu, 28 Apr 2022 17:25:06 +0000
Message-ID: <170792.rc861141858@nixpkgs.nixlore.dev>
In-Reply-To: <170792.patch.865d79bb5b5f@nixpkgs.nixlore.dev>
References: <170792@nixpkgs.nixlore.dev> <170792.patch.865d79bb5b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170792#discussion_r861141858
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/elmerfem/default.nix b/pkgs/applications/science/physics/elmerfem/default.nix
> @@ -13,19 +13,42 @@ stdenv.mkDerivation rec {
> [...]
> +    cmake
> +    gfortran
> +    pkg-config
> +    git
> +    qt5.wrapQtAppsHook
> +  ];
> +  buildInputs = [
> +    mpi blas liblapack

Can you separate these onto their own lines?
