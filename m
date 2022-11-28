From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocm-related: build documentation by default
Date: Mon, 28 Nov 2022 10:43:56 +0000
Message-ID: <203301.rc1033385577@nixpkgs.nixlore.dev>
In-Reply-To: <203301.rc1033010909@nixpkgs.nixlore.dev>
References: <203301@nixpkgs.nixlore.dev> <203301.rc1033010909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203301#discussion_r1033385577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miopen/default.nix b/pkgs/development/libraries/miopen/default.nix
> @@ -92,6 +86,12 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>      clang
>      llvm
> +    latex
> +    doxygen
> +    sphinx
> +    python3Packages.sphinx_rtd_theme
> +    python3Packages.breathe
> +    python3Packages.myst-parser

That packages end up in buildInputs which should truly be in nativeBuildInputs
