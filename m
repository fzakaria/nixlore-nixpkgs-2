From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Second attempt at adding PeerTube package
Date: Mon, 15 Mar 2021 10:25:54 +0000
Message-ID: <106492.rc594214036@nixpkgs.nixlore.dev>
In-Reply-To: <106492.rc593804099@nixpkgs.nixlore.dev>
References: <106492@nixpkgs.nixlore.dev> <106492.rc593804099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106492#discussion_r594214036
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,186 @@
> [...]
> +      "${name}" = {
> +        inherit uid;
> +        group = cfg.group;
> +        description = "Peertube user";
> +        home = cfg.runtimeDir;
> +        useDefaultShell = true;
> +        # todo: fix this. needed for postgres authentication
> +        password = "peertube";

True, it might do, but I didn't work that out yet. Yeah that's why I suggested maybe just getting the `pkg` in might be easier, since modules are always a bit more opinionated..
