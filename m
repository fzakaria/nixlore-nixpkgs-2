From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Fri, 28 Jan 2022 21:52:55 +0000
Message-ID: <157046.rc794912626@nixpkgs.nixlore.dev>
In-Reply-To: <157046.rc794357675@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.rc794357675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794912626
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,462 @@
> [...]
> +      };
> +
> +      privateKeyFile = mkOption {
> +        type = types.path;
> +        description = ''
> +          Path to private key file, generated automatically if it does not exist.
> +        '';
> +      };

sounds like a good idea if having the key in secret management is not crucial (eg because it has to stable over long periods).
