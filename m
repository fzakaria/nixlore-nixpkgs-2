From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: replace deprecated variables
Date: Fri, 04 Jun 2021 21:28:15 +0000
Message-ID: <123834.rc645865762@nixpkgs.nixlore.dev>
In-Reply-To: <123834.rc637171298@nixpkgs.nixlore.dev>
References: <123834@nixpkgs.nixlore.dev> <123834.rc637171298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123834#discussion_r645865762
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -69,6 +70,17 @@ in
>        type = types.package;
>        description = "Minio package to use.";
>      };
> +
> +    extraConfig = mkOption {
> +        type = types.attrsOf types.str;
> +        default = {};
> +        example = { MINIO_ROOT_USER = "minio"; };

I remove this here can be done in a sparate MR
