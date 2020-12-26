From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Sat, 26 Dec 2020 19:14:20 +0000
Message-ID: <107505.rc549021757@nixpkgs.nixlore.dev>
In-Reply-To: <107505.rc548543065@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.rc548543065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r549021757
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lotide.nix b/nixos/modules/services/web-apps/lotide.nix
> @@ -0,0 +1,104 @@
> [...]
> +      '';
> +
> +      example = "/var/lotide/imgs";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.lotide = {

Can you give some more detail on that? Does that mean that the `lotide.service` or `hitide.service` file from upstream can be included here? How can I point to the actual path in the upstream repository? How can I make them configurable from nix?
