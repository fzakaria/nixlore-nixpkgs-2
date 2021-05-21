From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: replace deprecated variables
Date: Fri, 21 May 2021 19:19:06 +0000
Message-ID: <123834.rc637167163@nixpkgs.nixlore.dev>
In-Reply-To: <123834.patch.b1b9e003dcc4@nixpkgs.nixlore.dev>
References: <123834@nixpkgs.nixlore.dev> <123834.patch.b1b9e003dcc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123834#discussion_r637167163
X-GitHub-Login: aanderse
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

Indentation is off. 2 spaces per level please.
