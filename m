From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-shelly-exporter: init at 1.0.0
Date: Mon, 30 Jan 2023 21:43:57 +0000
Message-ID: <213534.rc1091194641@nixpkgs.nixlore.dev>
In-Reply-To: <213534.patch.9f17e032e7e7@nixpkgs.nixlore.dev>
References: <213534@nixpkgs.nixlore.dev> <213534.patch.9f17e032e7e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213534#discussion_r1091194641
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
If example is the same as default we should omit it.
