From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Fri, 16 Apr 2021 15:58:46 +0000
Message-ID: <119638.rc614953789@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r614953789
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -644,6 +667,10 @@ in {
>              priority = 201;
>              extraConfig = "root ${cfg.home};";
>            };
> +            "~ ^/nix-apps" = {
> +              priority = 201;
> +              extraConfig = "root ${cfg.home};";
> +            };

This indentation looks off.
