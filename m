From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Mon, 31 Jan 2022 21:39:36 +0000
Message-ID: <157046.rc796085558@nixpkgs.nixlore.dev>
In-Reply-To: <157046.rc796071970@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.rc796071970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r796085558
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,473 @@
> [...]
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = ''
> +          Path to a file containg ACL policies.
> +        '';
> +      };
> +
> +      extraSettings = mkOption {

Sorted
