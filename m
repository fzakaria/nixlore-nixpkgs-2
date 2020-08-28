From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Fri, 28 Aug 2020 14:49:59 +0000
Message-ID: <96511.rc479355637@nixpkgs.nixlore.dev>
In-Reply-To: <96511.patch.121bc17ab970@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.patch.121bc17ab970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r479355637
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/rtl_433.nix b/nixos/modules/services/monitoring/prometheus/exporters/rtl_433.nix
> @@ -0,0 +1,75 @@
> [...]
> +  in
> +  {
> +    rtl433Flags = lib.mkOption {
> +      type = lib.types.str;
> +      default = "";
> +      example = "-R 19";
> +      description = ''
> +        Flags passed verbatim to rtl_433_prometheus binary.

That seems incorrect -- the flags are passed to rtl_433, not rtl_433_prometheus.
