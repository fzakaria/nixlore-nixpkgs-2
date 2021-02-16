From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/artifactory: init at 1.9.0
Date: Tue, 16 Feb 2021 10:05:20 +0000
Message-ID: <111364.rc576698560@nixpkgs.nixlore.dev>
In-Reply-To: <111364.patch.458fafa8fc9c@nixpkgs.nixlore.dev>
References: <111364@nixpkgs.nixlore.dev> <111364.patch.458fafa8fc9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111364#discussion_r576698560
X-GitHub-Login: lbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/artifactory.nix b/nixos/modules/services/monitoring/prometheus/exporters/artifactory.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.prometheus.exporters.artifactory;
> +in
> +{
> +  port = 9531;

Port already defined in the table of default allocations:

https://github.com/prometheus/prometheus/wiki/Default-port-allocations
