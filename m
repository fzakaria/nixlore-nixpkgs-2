From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Tue, 28 Dec 2021 14:29:59 +0000
Message-ID: <152333.rc775934380@nixpkgs.nixlore.dev>
In-Reply-To: <152333.rc775925318@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev> <152333.rc775925318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#discussion_r775934380
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/webhook.nix b/nixos/modules/services/web-servers/webhook.nix
> @@ -0,0 +1,91 @@
> [...]
> +        '';
> +      };
> +    };
> +
> +    users = {
> +      users = mkIf (cfg.user == null) {
> +        webhook.isSystemUser = true;
> +        inherit group;

at least amuled and quassel, i'm pretty sure there's a few more but can't remember off the top of my head.
