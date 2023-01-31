From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-shelly-exporter: init at 1.0.0
Date: Tue, 31 Jan 2023 06:50:26 +0000
Message-ID: <213534.rc1091516611@nixpkgs.nixlore.dev>
In-Reply-To: <213534.rc1091194641@nixpkgs.nixlore.dev>
References: <213534@nixpkgs.nixlore.dev> <213534.rc1091194641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213534#discussion_r1091516611
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/shelly.nix b/nixos/modules/services/monitoring/prometheus/exporters/shelly.nix
> @@ -0,0 +1,42 @@
> [...]
> +      description = lib.mdDoc ''
> +        The address to listen on for HTTP requests
> +      '';
> +    };
> +    listen-port = mkOption {
> +      type = types.port;
> +      default = 9784;
> +      example = 9784;

Thanks, just fixed it.
