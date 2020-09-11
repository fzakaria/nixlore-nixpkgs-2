From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Fri, 11 Sep 2020 11:34:21 +0000
Message-ID: <97372.rc486985919@nixpkgs.nixlore.dev>
In-Reply-To: <97372.r486727298@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.r486727298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r486985919
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/timescale-prometheus.nix b/nixos/modules/services/monitoring/timescale-prometheus.nix
> @@ -0,0 +1,272 @@
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.timescale-prometheus;
> +        defaultText = "pkgs.timescale-prometheus";
> +        description = "The timescale-prometheus package to use.";
> +      };
> +
> +      async-acks = mkOption {

Purely a style thing, feel free to ignore, but I'm curious why you chose `-` instead of camel case when almost every NixOS module uses camel case.
