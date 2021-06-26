From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 17:52:26 +0000
Message-ID: <128189.rc659204661@nixpkgs.nixlore.dev>
In-Reply-To: <128189.patch.1002ce25a07e@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.patch.1002ce25a07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659204661
X-GitHub-Login: aanderse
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

> I don't have much experience with the systemd hardening flags, would like a second opinion on this.

From a quick glance at their website it seems upstream may not have an opinion on this :disappointed: Maybe you could ask their opinion on it. Maybe make a PR upstream to add these changes to their `systemd` unit and see what they say?
