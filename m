From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kea: init
Date: Tue, 13 Jul 2021 23:31:52 +0000
Message-ID: <129980.rc669176565@nixpkgs.nixlore.dev>
In-Reply-To: <129980.patch.caf70ceed4f6@nixpkgs.nixlore.dev>
References: <129980@nixpkgs.nixlore.dev> <129980.patch.caf70ceed4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129980#discussion_r669176565
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -0,0 +1,361 @@
> [...]
> +    };
> +  })
> +
> +  (mkIf cfg.dhcp6.enable {
> +
> +    environment.etc."kea/dhcp6-server.conf".source = dhcp6Config;
> +
> +    systemd.services.kea-dhcp6-server = mkIf cfg.dhcp6.enable {

Same here
