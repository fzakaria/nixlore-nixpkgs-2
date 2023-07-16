From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trust-dns: init
Date: Sun, 16 Jul 2023 03:09:25 +0000
Message-ID: <243244.rc1264598821@nixpkgs.nixlore.dev>
In-Reply-To: <243244.rc1262392866@nixpkgs.nixlore.dev>
References: <243244@nixpkgs.nixlore.dev> <243244.rc1262392866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243244#discussion_r1264598821
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/trust-dns.nix b/nixos/modules/services/networking/trust-dns.nix
> @@ -0,0 +1,175 @@
> [...]
> +          - [Example settings](https://github.com/bluejekyll/trust-dns/blob/main/tests/test-data/test_configs/example.toml)
> +        '';
> +        type = types.submodule {
> +          freeformType = toml.type;
> +          options = {
> +            listen_addrs_ipv4 = mkOption {
> +              type = types.listOf types.str;
> +              default = [];

This makes sense to me.
