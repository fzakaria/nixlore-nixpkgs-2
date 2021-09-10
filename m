From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Fri, 10 Sep 2021 20:36:03 +0000
Message-ID: <136233.rc706455770@nixpkgs.nixlore.dev>
In-Reply-To: <136233.patch.1f934dad304e@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.patch.1f934dad304e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r706455770
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/owncast.nix b/nixos/modules/services/misc/owncast.nix
> @@ -0,0 +1,101 @@
> [...]
> +      type = types.str;
> +      default = "owncast";
> +      description = "Group under which owncast runs.";
> +    };
> +
> +    listen = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";

Is this really the value you want? Given that the `default` value of `port` is `80` my assumption is that this is meant to sit behind a reverse proxy... 🤔
