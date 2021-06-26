From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 19:58:38 +0000
Message-ID: <128189.rc659217650@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659204661@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659204661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659217650
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +        Restart = "on-failure";
> +
> +        User = cfg.user;
> +        Group = cfg.group;
> +
> +        RuntimeDirectory = "nats";
> +
> +        # Hardening

Good idea, will do this! But first have to read up a bit on what these hardening options actually do.
