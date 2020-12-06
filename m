From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/py-air-control: init
Date: Sun, 06 Dec 2020 14:02:14 +0000
Message-ID: <106067.rc537045139@nixpkgs.nixlore.dev>
In-Reply-To: <106067.patch.4948743705ae@nixpkgs.nixlore.dev>
References: <106067@nixpkgs.nixlore.dev> <106067.patch.4948743705ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106067#discussion_r537045139
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/py-air-control.nix b/nixos/modules/services/monitoring/prometheus/exporters/py-air-control.nix
> @@ -0,0 +1,62 @@
> [...]
> +      pyPkgs.py-air-control-exporter
> +  ]);
> +
> +  workingDir = "/var/lib/${cfg.stateDir}";
> +
> +in
> +{
> +  port = 9896;

This port has been added to the [Prometheus' port allocations table](https://github.com/prometheus/prometheus/wiki/Default-port-allocations).
