From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: support SSE-C for S3 primary storage
Date: Fri, 24 Feb 2023 11:24:39 +0000
Message-ID: <217515.rc1116856108@nixpkgs.nixlore.dev>
In-Reply-To: <217515.rc1116412729@nixpkgs.nixlore.dev>
References: <217515@nixpkgs.nixlore.dev> <217515.rc1116412729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217515#discussion_r1116856108
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -514,6 +514,30 @@ in {
> [...]
> +              openssl rand 32 | base64
> +              ```
> +
> +              [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/ServerSideEncryptionCustomerKeys.html
> +            '';
> +          };
> +          sseCKeyFile = mkOption {
> +            type = types.str;

https://github.com/NixOS/nixpkgs/blob/8008e73c3878ec4b4e9633c89c5113c1cfc6abbe/nixos/modules/services/web-apps/nextcloud.nix#L518
