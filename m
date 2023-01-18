From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Wed, 18 Jan 2023 20:57:56 +0000
Message-ID: <206995.rc1080548418@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1080531461@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1080531461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1080548418
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -1,48 +1,82 @@
> [...]
> +, fetchurl
> +, cmake
> +, ninja
> +, gfortran
> +, libpthreadstubs
> +, lapack
> +, blas
> +, cudatoolkit

This is already done here: https://github.com/NixOS/nixpkgs/pull/206995/commits/4f9a886672a622f01bff9890c7ded2fa45d660bc#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R36123
