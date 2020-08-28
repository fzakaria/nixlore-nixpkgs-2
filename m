From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Fri, 28 Aug 2020 00:58:13 +0000
Message-ID: <96511.rc478773672@nixpkgs.nixlore.dev>
In-Reply-To: <96511.patch.121bc17ab970@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.patch.121bc17ab970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r478773672
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/rtl_433.nix b/nixos/modules/services/monitoring/prometheus/exporters/rtl_433.nix
> @@ -0,0 +1,84 @@
> [...]
> +      location = mkOption {
> +        type = str;
> +        description = "Location to match.";
> +      };
> +    };
> +  in
> +  {
> +    flags = mkOption {

I would rename to e.g. rtl433Flags to avoid confusion with extraFlags.
