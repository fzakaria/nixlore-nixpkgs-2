From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding a frp client and server module with a test
Date: Fri, 02 Jun 2023 10:56:49 +0000
Message-ID: <235419.rc1214225787@nixpkgs.nixlore.dev>
In-Reply-To: <235419.patch.78e92fc63f19@nixpkgs.nixlore.dev>
References: <235419@nixpkgs.nixlore.dev> <235419.patch.78e92fc63f19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235419#discussion_r1214225787
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp-client.nix b/nixos/modules/services/networking/frp-client.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +      settings = mkOption {
> +        type = settingsFormat.type;
> +        default = { };
> +        description = lib.mdDoc ''
> +          frp client configuration, for configuration options see the example on [github](https://github.com/fatedier/frp/blob/dev/conf/frpc_full.ini)
> +        '';
> +        example = literalExpression ''

I do not think `literalExpression` is needed here.
