From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Mon, 03 May 2021 17:27:08 +0000
Message-ID: <104457.rc625242322@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r625242322
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,557 @@
> [...]
> +    };
> +    spamAssassinRules = mkOption {
> +      type = with types; nullOr path;
> +      default = "${cfg.package.sa_config}/user/.spamassassin/user_prefs";
> +      description = "SpamAssassin configuration specific to public-inbox.";
> +    };
> +    settings = mkOption {
> +      description = "Settings for the public-inbox config file.";

Can you link to an upstream resource for showing all available options?
