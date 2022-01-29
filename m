From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Sat, 29 Jan 2022 11:31:30 +0000
Message-ID: <157046.rc795042574@nixpkgs.nixlore.dev>
In-Reply-To: <157046.rc794357675@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.rc794357675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r795042574
X-GitHub-Login: kradalby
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

Yes, it is needed, but it can be rotated "at will" if a user desire. So it will be automatically generated if it doesnt exist.
