From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxlog_exporter: 1.3.0 -> 1.8.1 + module w/ tests
Date: Mon, 21 Dec 2020 18:30:00 +0000
Message-ID: <107292.rc546862699@nixpkgs.nixlore.dev>
In-Reply-To: <107292.patch.65fd0312778c@nixpkgs.nixlore.dev>
References: <107292@nixpkgs.nixlore.dev> <107292.patch.65fd0312778c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107292#discussion_r546862699
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nginxlog.nix b/nixos/modules/services/monitoring/prometheus/exporters/nginxlog.nix
> @@ -0,0 +1,51 @@
> [...]
> +      description = ''
> +        Path under which to expose metrics.
> +      '';
> +    };
> +  };
> +
> +  serviceOpts = let
> +    config = {

I'd prefer the use of something like `configuration` or even `defaultSettings` instead of shadowing config.
