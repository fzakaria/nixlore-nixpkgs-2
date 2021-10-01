From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Fri, 01 Oct 2021 11:28:25 +0000
Message-ID: <139604.rc720167747@nixpkgs.nixlore.dev>
In-Reply-To: <139604.patch.c5d08ebee180@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.patch.c5d08ebee180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r720167747
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -304,6 +304,113 @@ in {
> [...]
> +            '';
> +          };
> +          hostname = mkOption {
> +            type = types.nullOr types.str;
> +            default = null;
> +            example = "example.com";
> +            description = ''
> +              Required for some non-Amazon implementations.

Does that mean, it's for services that are not from Amazon, but speak the "S3 protocol"? Anyways, please give some more context here.
