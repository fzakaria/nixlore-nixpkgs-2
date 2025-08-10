From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Sun, 10 Aug 2025 16:16:38 +0000
Message-ID: <239198.rc2265348198@nixpkgs.nixlore.dev>
In-Reply-To: <239198.patch.e96522be1cff@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev> <239198.patch.e96522be1cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#discussion_r2265348198
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -444,6 +447,12 @@ in
>        example = "php82";
>      };
>  
> +    enableCompressedAssets = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;

Am I getting it right that we're serving storing the same data compressed in _several_ formats now by default?
