From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trust-dns: init
Date: Thu, 13 Jul 2023 11:01:06 +0000
Message-ID: <243244.rc1262395468@nixpkgs.nixlore.dev>
In-Reply-To: <243244.rc1262392130@nixpkgs.nixlore.dev>
References: <243244@nixpkgs.nixlore.dev> <243244.rc1262392130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243244#discussion_r1262395468
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/trust-dns.nix b/nixos/modules/services/networking/trust-dns.nix
> @@ -0,0 +1,175 @@
> [...]
> +        default = pkgs.trust-dns;
> +        defaultText = "pkgs.trust-dns";
> +        description = mdDoc ''
> +          Trust-dns package to use.
> +          Only `bin/named` need be provided: the other trust-dns utilities (client and resolver) are not needed.
> +        '';
> +      };
> +      quiet = mkOption {

oh, I think it's because you pass the verbosity as the flag name right ?
if it turns out to be too much work, feel free to leave as is.
