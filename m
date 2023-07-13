From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trust-dns: init
Date: Thu, 13 Jul 2023 11:05:55 +0000
Message-ID: <243244.rc1262400776@nixpkgs.nixlore.dev>
In-Reply-To: <243244.patch.64645a696a48@nixpkgs.nixlore.dev>
References: <243244@nixpkgs.nixlore.dev> <243244.patch.64645a696a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243244#discussion_r1262400776
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/trust-dns.nix b/nixos/modules/services/networking/trust-dns.nix
> @@ -0,0 +1,175 @@
> [...]
> +        '';
> +      };
> +      zone_type = mkOption {
> +        type = types.enum [ "Primary" "Secondary" "Hint" "Forward" ];
> +        default = "Primary";
> +        description = mdDoc ''
> +          One of:
> +          - "Primary" (the master, authority for the zone).

this is very much a noob comment, so feel free to ignore.
Is there somewhere where those are documented so we could add a link there as to what these are and how to make a choice.
