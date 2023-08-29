From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Tue, 29 Aug 2023 14:48:45 +0000
Message-ID: <119132.rc1308954611@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc961089862@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc961089862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r1308954611
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,438 @@
> [...]
> +
> +let
> +  cfg = config.services.mobilizon;
> +
> +  user = "mobilizon";
> +  group = "mobilizon";
> +
> +  package = pkgs.mobilizon;

I added a package option, I think my impression of the existing convention was wrong also.
