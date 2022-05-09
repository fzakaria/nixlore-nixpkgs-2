From: "grindhold" <grindhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmerfem: make elmerfem-9.0 run properly
Date: Mon, 09 May 2022 08:42:19 +0000
Message-ID: <170792.rc867772952@nixpkgs.nixlore.dev>
In-Reply-To: <170792.rc867558607@nixpkgs.nixlore.dev>
References: <170792@nixpkgs.nixlore.dev> <170792.rc867558607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170792#discussion_r867772952
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/elmerfem/default.nix b/pkgs/applications/science/physics/elmerfem/default.nix
> @@ -13,19 +13,45 @@ stdenv.mkDerivation rec {
> [...]
> +    qt5.wrapQtAppsHook
> +  ];
> +  buildInputs = [
> +    mpi
> +    blas
> +    liblapack
> +    libsForQt5.qt5.qtbase
> +    libsForQt5.qt5.qtscript

done
