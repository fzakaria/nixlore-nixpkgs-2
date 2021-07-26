From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Mon, 26 Jul 2021 20:54:13 +0000
Message-ID: <119638.rc676937310@nixpkgs.nixlore.dev>
In-Reply-To: <119638.rc675471687@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.rc675471687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r676937310
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -547,21 +560,32 @@ in {
>              ''}
>  
>              ln -sf ${cfg.package}/apps ${cfg.home}/
> +            rm -rf ${cfg.home}/nix-apps
> +            mkdir -p ${cfg.home}/nix-apps

Fair enough :+1:
