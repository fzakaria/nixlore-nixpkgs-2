From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Prometheus unbound exporter
Date: Tue, 27 Apr 2021 15:43:26 +0000
Message-ID: <120492.rc621338359@nixpkgs.nixlore.dev>
In-Reply-To: <120492.patch.ba13dc065269@nixpkgs.nixlore.dev>
References: <120492@nixpkgs.nixlore.dev> <120492.patch.ba13dc065269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120492#discussion_r621338359
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix b/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix
> @@ -0,0 +1,54 @@
> [...]
> +    };
> +
> +    socketPath = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      example = "/run/unbound/unbound.socket";
> +      description = ''
> +        Path to the unbound socket

```suggestion
        Path to the unbound socket.
```
