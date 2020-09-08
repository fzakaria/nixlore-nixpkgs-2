From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Tue, 08 Sep 2020 12:03:06 +0000
Message-ID: <97372.rc484862778@nixpkgs.nixlore.dev>
In-Reply-To: <97372@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r484862778
X-GitHub-Login: aanderse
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

I'm not a fan of passwords in the nix store. We shouldn't do this. :-1:
