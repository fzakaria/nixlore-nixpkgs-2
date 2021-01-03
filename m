From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-mpd-exporter: init at 0.1.0
Date: Sun, 03 Jan 2021 20:13:45 +0000
Message-ID: <108342.rc551049343@nixpkgs.nixlore.dev>
In-Reply-To: <108342.patch.7b2fe9de05f4@nixpkgs.nixlore.dev>
References: <108342@nixpkgs.nixlore.dev> <108342.patch.7b2fe9de05f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108342#discussion_r551049343
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mpd.nix b/nixos/modules/services/monitoring/prometheus/exporters/mpd.nix
> @@ -0,0 +1,51 @@
> [...]
> +  cfg = config.services.prometheus.exporters.mpd;
> +in
> +{
> +  port = 9123;
> +  extraOpts = {
> +    port = mkOption {
> +      type = types.port;
> +      default = "9123";

https://github.com/prometheus/prometheus/wiki/Default-port-allocations
