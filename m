From: "booklearner" <booklearner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Sun, 06 Nov 2022 21:00:55 +0000
Message-ID: <180598.rc1014891693@nixpkgs.nixlore.dev>
In-Reply-To: <180598.rc1014638987@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.rc1014638987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r1014891693
X-GitHub-Login: booklearner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -0,0 +1,96 @@
> [...]
> +        '';
> +      };
> +    };
> +
> +    smtps = {
> +      port = mkOption {
> +        type = types.port;
> +        default = 445;

Good catch, thanks!

I opened a PR to fix this: https://github.com/NixOS/nixpkgs/pull/199905
