From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromamba: 0.14.1 -> 0.15.0
Date: Mon, 23 Aug 2021 09:02:16 +0000
Message-ID: <135329.rc693791839@nixpkgs.nixlore.dev>
In-Reply-To: <135329.patch.799908d71c4b@nixpkgs.nixlore.dev>
References: <135329@nixpkgs.nixlore.dev> <135329.patch.799908d71c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135329#discussion_r693791839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/micromamba/default.nix b/pkgs/tools/package-management/micromamba/default.nix
> @@ -7,17 +7,42 @@ let
> [...]
> +      (fetchpatch {
> +        url = "https://raw.githubusercontent.com/mamba-org/boa-forge/f766da0cc18701c4d107a41de22417a65b53cc2d/libsolv/conda_variant_priorization.patch";
> +        sha256 = "1iic0yx7h8s662hi2jqx68w5kpyrab4fr017vxd4wyxb6wyk35dd";
> +      })
> +      (fetchpatch {
> +        url = "https://raw.githubusercontent.com/mamba-org/boa-forge/f766da0cc18701c4d107a41de22417a65b53cc2d/libsolv/memcpy_to_memmove.patch";
> +        sha256 = "1c9ir40l6crcxllj5zwhzbrbgibwqaizyykd0vip61gywlfzss64";
> +      })

Can you add a short comment why we want those patches? Do they solve compilation issues?
