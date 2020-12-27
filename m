From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Sun, 27 Dec 2020 14:54:27 +0000
Message-ID: <107505.rc549122577@nixpkgs.nixlore.dev>
In-Reply-To: <107505.rc548543065@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.rc548543065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r549122577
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

So the package needs to install them properly, okay.
And there's no way for a user of the service definition to overwrite values in the definition?
