From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.10 -> 0.3.12
Date: Mon, 26 Oct 2020 17:41:21 +0000
Message-ID: <101780.rc512150143@nixpkgs.nixlore.dev>
In-Reply-To: <101780.patch.3b4cd4f4dacd@nixpkgs.nixlore.dev>
References: <101780@nixpkgs.nixlore.dev> <101780.patch.3b4cd4f4dacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101780#discussion_r512150143
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -144,12 +144,6 @@ stdenv.mkDerivation rec {
>      buildPackages.stdenv.cc
>    ];
>  
> -  # Disable an optimisation which seems to cause issues, pending an
> -  # upstream fix: https://github.com/xianyi/OpenBLAS/issues/2496

this appears to have been closed upstream
