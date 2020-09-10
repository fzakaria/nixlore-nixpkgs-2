From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Thu, 10 Sep 2020 12:15:17 +0000
Message-ID: <97372.rc486287919@nixpkgs.nixlore.dev>
In-Reply-To: <97372.rc484862778@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.rc484862778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r486287919
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,262 @@
> [...]
> +        type = types.str;
> +        default = "timescale";
> +        description = ''
> +          The TimescaleDB database [TS_PROM_DB_NAME] (default "timescale")
> +        '';
> +      };
> +
> +      db-password = mkOption {

Thanks for pointing this out.
I wonder if my head is now able to come up with a solution.
