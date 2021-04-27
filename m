From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Prometheus unbound exporter
Date: Tue, 27 Apr 2021 06:04:24 +0000
Message-ID: <120492.rc620891097@nixpkgs.nixlore.dev>
In-Reply-To: <120492.rc620614727@nixpkgs.nixlore.dev>
References: <120492@nixpkgs.nixlore.dev> <120492.rc620614727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120492#discussion_r620891097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix b/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix
> @@ -0,0 +1,72 @@
> [...]
> +        Additional parameters passed to <command>unbound-telemetry</command>.
> +      '';
> +    };
> +  };
> +
> +  serviceOpts = mkMerge ([{
> +    serviceConfig = {
> +      # User = "unbound";

I think it would be required in shm mode which is not fully implemented.
