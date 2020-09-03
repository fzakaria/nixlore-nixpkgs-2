From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Thu, 03 Sep 2020 20:06:05 +0000
Message-ID: <96830.rc483224344@nixpkgs.nixlore.dev>
In-Reply-To: <96830.rc481063996@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.rc481063996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483224344
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,227 @@
> [...]
> +        default = "unifi";
> +        description = ''
> +          Database name. Database should exist.
> +        '';
> +      };
> +      verify_ssl = mkOption {
> +        type = types.bool;
> +        default = false;

This is for the influxdb connection, not the unifi one
