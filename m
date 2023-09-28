From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/librenms: init at 23.9.1
Date: Thu, 28 Sep 2023 14:37:50 +0000
Message-ID: <233991.rc1340259885@nixpkgs.nixlore.dev>
In-Reply-To: <233991.rc1340228451@nixpkgs.nixlore.dev>
References: <233991@nixpkgs.nixlore.dev> <233991.rc1340228451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233991#discussion_r1340259885
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/librenms/default.nix b/pkgs/servers/monitoring/librenms/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +let
> +  package = (import ./composition.nix {
> +    inherit pkgs;
> +    inherit (stdenv.hostPlatform) system;
> +    noDev = true; # Disable development dependencies
> +    php = php82;
> +  });
> +

Yes, but first I want to finish the distributed pollers feature.
