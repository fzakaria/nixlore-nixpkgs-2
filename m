From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homepage-dashboard: init at 0.6.21
Date: Thu, 13 Jul 2023 10:35:38 +0000
Message-ID: <243094.rc1262368155@nixpkgs.nixlore.dev>
In-Reply-To: <243094.patch.3de6be09518a@nixpkgs.nixlore.dev>
References: <243094@nixpkgs.nixlore.dev> <243094.patch.3de6be09518a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243094#discussion_r1262368155
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -0,0 +1,55 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment = {
> +        HOMEPAGE_CONFIG_DIR = "/var/lib/homepage-dashboard";
> +        PORT = "${toString cfg.listenPort}";
> +      };
> +
> +      serviceConfig = {

On the long run, extra hardening would be nice. :)
