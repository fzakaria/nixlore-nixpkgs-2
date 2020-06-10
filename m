From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-bitcoin-exporter: init
Date: Wed, 10 Jun 2020 21:47:42 +0000
Message-ID: <89267.rc438426938@nixpkgs.nixlore.dev>
In-Reply-To: <89267.rc438377625@nixpkgs.nixlore.dev>
References: <89267@nixpkgs.nixlore.dev> <89267.rc438377625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89267#discussion_r438426938
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/bitcoin.nix b/nixos/modules/services/monitoring/prometheus/exporters/bitcoin.nix
> @@ -0,0 +1,82 @@
> [...]
> +      type = types.port;
> +      default = 8332;
> +      description = ''
> +        RPC port number.
> +      '';
> +    };
> +
> +    refreshSeconds = mkOption {

Opened suggestion to upstream: https://github.com/jvstein/bitcoin-prometheus-exporter/issues/12
