From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 12 Apr 2021 00:00:50 +0000
Message-ID: <119110.rc611265454@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc611197775@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc611197775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611265454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,357 @@
> [...]
> +        default = true;
> +        description = "Configure local PostgreSQL database server for PeerTube.";
> +      };
> +
> +      host = lib.mkOption {
> +        type = lib.types.str;
> +        default = "/run/postgresql";
> +        example = "192.168.15.47";

I thought they are not both shown on search.nixos.org but they are.
