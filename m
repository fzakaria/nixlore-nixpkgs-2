From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Mon, 27 Sep 2021 23:59:54 +0000
Message-ID: <139604.rc717125288@nixpkgs.nixlore.dev>
In-Reply-To: <139604.rc716984388@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.rc716984388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r717125288
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -304,6 +304,124 @@ in {
> [...]
> +          key = mkOption {
> +            type = types.str;
> +            example = "EJ39ITYZEUH5BGWDRUFY";
> +            description = ''
> +              The access key for the S3 bucket.
> +            '';
> +          };
> +          secret = mkOption {

Ideally yes. We should work toward that. A separate PR perhaps?
