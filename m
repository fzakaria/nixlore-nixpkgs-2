From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 11 Feb 2021 00:21:25 +0000
Message-ID: <109561.rc574179181@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc574081628@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc574081628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r574179181
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,196 @@
> [...]
> +            '';
> +          };
> +          disable_federation = lib.mkOption {
> +            type = lib.types.bool;
> +            default = true;
> +            description = ''
> +              Disables federation. Dendrite will not be able to make
> +              any outbound HTTP requeststo other servers and the federation

Good catch :)
