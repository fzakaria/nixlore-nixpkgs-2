From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.imagededup: init at 0.3.2
Date: Sun, 23 Jul 2023 18:33:16 +0000
Message-ID: <242522.rc1271541016@nixpkgs.nixlore.dev>
In-Reply-To: <242522.patch.a1c61ad97b37@nixpkgs.nixlore.dev>
References: <242522@nixpkgs.nixlore.dev> <242522.patch.a1c61ad97b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242522#discussion_r1271541016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagededup/default.nix b/pkgs/development/python-modules/imagededup/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  ViT = fetchurl {
> +    url = "https://download.pytorch.org/models/vit_b_16_swag-9ac1b537.pth";
> +    hash = "sha256-msG1N42ZJ71sg3TODNVX74Dhs/j7wYWd8zLE3J0P2CU=";
> +  };
> +  EfficientNet = fetchurl {
> +    url = "https://download.pytorch.org/models/efficientnet_b4_rwightman-7eb33cd5.pth";
> +    hash = "sha256-I6uLzVvb72GnpDuRrcrYH2Iv1/NvtJNaVpgo13iIxE4=";
> +  };

Can we get the paths for the symlinks below from here somehow?
