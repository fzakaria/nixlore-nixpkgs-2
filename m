From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Prometheus unbound exporter
Date: Mon, 26 Apr 2021 20:08:49 +0000
Message-ID: <120492.rc620612945@nixpkgs.nixlore.dev>
In-Reply-To: <120492.patch.ba13dc065269@nixpkgs.nixlore.dev>
References: <120492@nixpkgs.nixlore.dev> <120492.patch.ba13dc065269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120492#discussion_r620612945
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix b/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix
> @@ -0,0 +1,72 @@
> [...]
> +      type = types.enum [ "shm" "tcp" "uds" ];
> +      default = "shm";
> +      description = ''
> +        Which methods the exporter uses to get the information from unbound.
> +      '';
> +    };
> +
> +    listenAddress = mkOption {

No need to add that here, that's already added to each exporter module.
