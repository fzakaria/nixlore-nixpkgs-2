From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Wed, 28 Jul 2021 16:01:39 +0000
Message-ID: <116578.rc678445303@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc678241309@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc678241309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r678445303
X-GitHub-Login: MatthewCroughan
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

We can automate some of that work. But that's a long way away, and I'd rather get software into nixpkgs instead of eternal bikeshedding about how declarative something is, as if it's the job of the software to change right now, just because we want to package it.
