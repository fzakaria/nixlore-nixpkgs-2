From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Wed, 18 Aug 2021 18:19:15 +0000
Message-ID: <128189.rc691498336@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659204661@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659204661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r691498336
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

Unfortunately the upstream PR is not yet merged. The Nats developers have not responded for over a month. They were positive about the hardening options, and gave some feedback about *adding* some.

I also have been running a Nats server with this PR patched on nixpkgs stable on my server for over a month and haven't encountered any issues. So I think it's safe to move this PR forward and try to get it merged.
