From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector: add NixOS module
Date: Fri, 17 Mar 2023 10:41:09 +0000
Message-ID: <221169.rc1140068070@nixpkgs.nixlore.dev>
In-Reply-To: <221169.r1345691646@nixpkgs.nixlore.dev>
References: <221169@nixpkgs.nixlore.dev> <221169.r1345691646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221169#discussion_r1140068070
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/opentelemetry-collector.nix b/nixos/modules/services/opentelemetry-collector.nix
> @@ -0,0 +1,73 @@
> [...]
> +      '';
> +    };
> +
> +    configFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = lib.mdDoc ''
> +        Specify a path to a configuration file that Opentelemetry Collector should use.

nit:
```suggestion
        Specify a path to a configuration file that OpentTelemetry Collector should use.
```
