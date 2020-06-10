From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-apcupsd-exporter: new module
Date: Wed, 10 Jun 2020 21:10:00 +0000
Message-ID: <90077.rc438410120@nixpkgs.nixlore.dev>
In-Reply-To: <90077.patch.e45146d94bf6@nixpkgs.nixlore.dev>
References: <90077@nixpkgs.nixlore.dev> <90077.patch.e45146d94bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90077#discussion_r438410120
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/apcupsd.nix b/nixos/modules/services/monitoring/prometheus/exporters/apcupsd.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cfg = config.services.prometheus.exporters.apcupsd;
> +in
> +{
> +  port = 9162;
> +  extraOpts = {
> +    apcupsdAddress = mkOption {
> +      type = types.str;
> +      default = ":3551";

Does this connect to localhost by default? Probably a NIS thing, not familiar with it.
