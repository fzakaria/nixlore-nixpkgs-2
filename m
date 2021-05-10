From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Mon, 10 May 2021 17:13:34 +0000
Message-ID: <104457.rc629532543@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc625242322@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc625242322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r629532543
X-GitHub-Login: ju1m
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

Right, I've added that.
