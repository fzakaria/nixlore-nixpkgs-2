From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pihole exporter
Date: Sun, 23 May 2021 14:21:00 +0000
Message-ID: <123304.rc637554158@nixpkgs.nixlore.dev>
In-Reply-To: <123304.patch.07245189195c@nixpkgs.nixlore.dev>
References: <123304@nixpkgs.nixlore.dev> <123304.patch.07245189195c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123304#discussion_r637554158
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
> @@ -0,0 +1,74 @@
> [...]
> +      description = ''
> +        Hostname or address where to find the pihole webinterface
> +      '';
> +    };
> +    piholePort = mkOption {
> +      type = types.port;
> +      default = "80";
> +      example = "443";

Slight preference from me for actual ints, since port is a u16 but... I guess it doesn't really matter.
