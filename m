From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Better description, user and group handling
Date: Wed, 15 Dec 2021 14:39:47 +0000
Message-ID: <150846.rc769688124@nixpkgs.nixlore.dev>
In-Reply-To: <150846.patch.71c423671bce@nixpkgs.nixlore.dev>
References: <150846@nixpkgs.nixlore.dev> <150846.patch.71c423671bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150846#discussion_r769688124
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -178,11 +186,15 @@ in {
> [...]
>        };
> +
>        config = mkOption {
>          type = with types; nullOr lines;
>          default = defaultConfig;
>          description = ''
> -          Server configuration.
> +          Server configuration, see https://maddy.email for more information.

Users will love you if you make the link clickable :heart:
