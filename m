From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sun, 04 Jul 2021 20:57:08 +0000
Message-ID: <128189.rc663555790@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659204661@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659204661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r663555790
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

Small update: made a PR with hardening options on the upstream repo. Got positive feedback on it. I'll wait until it's accepted and merged, then I will update this PR.
