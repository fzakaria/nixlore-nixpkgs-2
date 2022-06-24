From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update cli11 and micromamba
Date: Fri, 24 Jun 2022 09:50:22 +0000
Message-ID: <178807.rc905907836@nixpkgs.nixlore.dev>
In-Reply-To: <178807.rc905881951@nixpkgs.nixlore.dev>
References: <178807@nixpkgs.nixlore.dev> <178807.rc905881951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178807#discussion_r905907836
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/micromamba/default.nix b/pkgs/tools/package-management/micromamba/default.nix
> @@ -1,20 +1,12 @@
> [...]
> -
> -    patches = [
> -      # Patch added by the mamba team
> -      (fetchpatch {
> -        url = "https://raw.githubusercontent.com/mamba-org/boa-forge/20530f80e2e15012078d058803b6e2c75ed54224/libsolv/conda_variant_priorization.patch";
> -        sha256 = "1iic0yx7h8s662hi2jqx68w5kpyrab4fr017vxd4wyxb6wyk35dd";
> -      })
> -    ];

Sorry, I should have pointed that out: I did not find out what that patch did and everything seems to build and run fine without it. I can't remember now if it broke the build when using the patch. Do you remember what it does?
