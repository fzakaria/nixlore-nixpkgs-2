From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Prometheus unbound exporter
Date: Mon, 26 Apr 2021 20:10:08 +0000
Message-ID: <120492.rc620613793@nixpkgs.nixlore.dev>
In-Reply-To: <120492.patch.ba13dc065269@nixpkgs.nixlore.dev>
References: <120492@nixpkgs.nixlore.dev> <120492.patch.ba13dc065269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120492#discussion_r620613793
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix b/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix
> @@ -0,0 +1,72 @@
> [...]
> +      default = null;
> +      example = "/run/unbound/unbound.socket";
> +      description = ''
> +        Path to the unbound socket
> +      '';
> +    };
> +
> +    extraParams = mkOption {

There's already `extraFlags` added to each prometheus exporter module. All already existing options are documented under https://nixos.org/manual/nixos/stable/index.html#module-services-prometheus-exporters-new-exporter
