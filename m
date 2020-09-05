From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Sat, 05 Sep 2020 11:34:58 +0000
Message-ID: <96830.rc483942278@nixpkgs.nixlore.dev>
In-Reply-To: <96830.rc483323476@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.rc483323476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483942278
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,227 @@
> [...]
> +      user = mkOption {
> +        type = types.str;
> +        default = "unifipoller";
> +        description = ''
> +          Username for the influxdb.
> +        '';
> +      };
> +      pass = mkOption {

Thanks for updating this, looks good!
