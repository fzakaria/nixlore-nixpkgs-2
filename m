From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Wed, 09 Sep 2020 20:36:22 +0000
Message-ID: <97372.rc485906909@nixpkgs.nixlore.dev>
In-Reply-To: <97372.rc484862778@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.rc484862778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r485906909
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

Neither am I. Is this implementation sufficient or have I missed something from passwordFile best practice?
