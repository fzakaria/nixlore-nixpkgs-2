From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Fri, 04 Sep 2020 15:20:15 +0000
Message-ID: <96830.rc483685229@nixpkgs.nixlore.dev>
In-Reply-To: <96830.rc483323476@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.rc483323476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483685229
X-GitHub-Login: elseym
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

thanks for your input 🙂
i've updated the description: now it's clearer that it is the choice of the user to store their passwords in the store or in a password file outside the store.
