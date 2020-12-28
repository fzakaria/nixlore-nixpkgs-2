From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Mon, 28 Dec 2020 21:30:01 +0000
Message-ID: <107505.rc549492636@nixpkgs.nixlore.dev>
In-Reply-To: <107505.rc548543065@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.rc548543065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r549492636
X-GitHub-Login: aanderse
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

Both NixOS and `systemd` excel here. Both allow extensive overriding to handle situations like this, both from the perspective of the distro and the perspective of the sysadmin.

Here is a reasonable starting point to learn about this: https://serverfault.com/questions/413397/how-to-set-environment-variable-in-systemd-service

Let me know if you have any questions.
