From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Wed, 28 Jul 2021 15:35:48 +0000
Message-ID: <116578.rc678421239@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc678241309@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc678241309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r678421239
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,151 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Open ports in the firewall for the server.
> +      '';
> +    };
> +
> +    withNpmAndGcc = mkOption {

> This service is only useful with access to the library of 3000+ nodes available from https://flows.nodered.org/search?type=node.

Thanks for the context. It sounds like the option doesn't make sense then... because it should always be true?
