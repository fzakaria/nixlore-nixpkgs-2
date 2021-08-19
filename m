From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Thu, 19 Aug 2021 14:39:07 +0000
Message-ID: <134657.rc692174421@nixpkgs.nixlore.dev>
In-Reply-To: <134657.patch.09c67b7232a8@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.patch.09c67b7232a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r692174421
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/noise/default.nix b/pkgs/development/ocaml-modules/noise/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-RhUtEh8sOzXIFTvDBXbeg6h+DwVJIJkilhQmYB6V/fM=";
> +  };
> +
> +  useDune2 = true;
> +
> +  minimumOCamlVersion = "4.05";
> +

`nativeBuildInputs` with `ppx_deriving` is missing.
