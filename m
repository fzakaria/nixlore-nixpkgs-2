From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Mon, 24 Apr 2023 10:36:51 +0000
Message-ID: <227401.rc1175100787@nixpkgs.nixlore.dev>
In-Reply-To: <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1175100787
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -215,6 +214,41 @@ in {
> [...]
> +            List of paths to the private keys used for TLS. Maddy will use SNI
> +            if multiple key and certificate pairs are selected.
> +          '';
> +          default = null;
> +        };
> +
> +        certPaths = mkOption {
> +          type = types.nullOr (types.listOf types.path );

extra whitespace before `)`
