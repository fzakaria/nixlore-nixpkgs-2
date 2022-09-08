From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.prometheus.exporters.ipmi: new module along with underlying ipmi_exporter package
Date: Thu, 08 Sep 2022 18:42:16 +0000
Message-ID: <188754.rc966307764@nixpkgs.nixlore.dev>
In-Reply-To: <188754.rc966297297@nixpkgs.nixlore.dev>
References: <188754@nixpkgs.nixlore.dev> <188754.rc966297297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188754#discussion_r966307764
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix b/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +with lib;
> +
> +let
> +  logPrefix = "services.prometheus.exporter.ipmi";
> +  cfg = config.services.prometheus.exporters.ipmi;
> +in {
> +  port = 9290;

It's handled in the parent module [here](https://github.com/NixOS/nixpkgs/blob/1f709c16104f43d0e67a14a5243ae94f1e03bcaf/nixos/modules/services/monitoring/prometheus/exporters.nix#L11).
