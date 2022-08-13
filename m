From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komga: add module
Date: Sat, 13 Aug 2022 20:09:19 +0000
Message-ID: <186356.rc945185215@nixpkgs.nixlore.dev>
In-Reply-To: <186356.patch.98fd70a4d54d@nixpkgs.nixlore.dev>
References: <186356@nixpkgs.nixlore.dev> <186356.patch.98fd70a4d54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186356#discussion_r945185215
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/komga.nix b/nixos/modules/services/web-apps/komga.nix
> @@ -0,0 +1,100 @@
> [...]
> +        type = types.str;
> +        default = "komga";
> +        description = ''
> +          Group under which komga runs.
> +        '';
> +      };
> +
> +      directory = mkOption {

By convention we can this option `stateDir` in NixOS.
