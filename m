From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Second attempt at adding PeerTube package
Date: Wed, 24 Feb 2021 22:07:48 +0000
Message-ID: <106492.rc582339830@nixpkgs.nixlore.dev>
In-Reply-To: <106492.patch.eb94a3205672@nixpkgs.nixlore.dev>
References: <106492@nixpkgs.nixlore.dev> <106492.patch.eb94a3205672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106492#discussion_r582339830
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,158 @@
> [...]
> +      };
> +    };
> +
> +    services.redis = {
> +      enable = true;
> +    };
> +
> +    services.postgresql = {

Same with the database, see the mastodon module.
