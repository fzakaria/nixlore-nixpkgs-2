From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Tue, 25 Jul 2023 04:41:52 +0000
Message-ID: <245184.rc1272990483@nixpkgs.nixlore.dev>
In-Reply-To: <245184.rc1272526191@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.rc1272526191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1272990483
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +    users.users = mkIf (cfg.user == "audiobookshelf") {
> +      audiobookshelf = {
> +        group = cfg.group;
> +        description = "Audiobookshelf Daemon user";
> +        isSystemUser = true;
> +      };
> +    };

So then should I remove the user & group options?
