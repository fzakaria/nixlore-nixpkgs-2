From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Sun, 20 Sep 2020 12:01:24 +0000
Message-ID: <97372.rc491684656@nixpkgs.nixlore.dev>
In-Reply-To: <97372.r492190627@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.r492190627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r491684656
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,294 @@
> [...]
> +        defaultText = "pkgs.timescale-prometheus";
> +        description = "The timescale-prometheus package to use.";
> +      };
> +
> +      asyncAcks = mkOption {
> +        type = types.nullOr types.bool;
> +        default = null;
> +        description = ''

Please be consistent with period at end of `description`.
