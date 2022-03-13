From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] DRAFT: netbox: init at 3.0.7
Date: Sun, 13 Mar 2022 23:56:23 +0000
Message-ID: <164057.rc825523300@nixpkgs.nixlore.dev>
In-Reply-To: <164057.patch.9492a3d63149@nixpkgs.nixlore.dev>
References: <164057@nixpkgs.nixlore.dev> <164057.patch.9492a3d63149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164057#discussion_r825523300
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -0,0 +1,249 @@
> [...]
> +
> +    # Timeout (in seconds) for a request to complete
> +    timeout = 120
> +
> +    # The maximum number of requests a worker can handle before being respawned
> +    max_requests = 5000
> +    max_requests_jitter = 500
> +  '';

My approach apparently used a gunicorn config file which is in upstreams contrib directory.

https://github.com/netbox-community/netbox/blob/develop/contrib/gunicorn.py
