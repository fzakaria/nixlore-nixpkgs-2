From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Fri, 25 Nov 2022 13:25:59 +0000
Message-ID: <117126.rc1032453360@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc1032160944@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc1032160944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1032453360
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon/mastodon-ext.nix b/nixos/tests/web-apps/mastodon/mastodon-ext.nix
> @@ -0,0 +1,253 @@
> [...]
> +        firewall.allowedTCPPorts = [ 55001 55002 ];
> +      };
> +
> +      services.redis.servers.mastodon = {
> +        enable = true;
> +        bind = "127.0.0.1";
> +        port = 31637;
> +      };

Removed these lines.
