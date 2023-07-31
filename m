From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 01:02:41 +0000
Message-ID: <246253.rc1278655725@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1278655725
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dcgm.nix b/nixos/modules/services/monitoring/prometheus/exporters/dcgm.nix
> @@ -0,0 +1,175 @@
> [...]
> +        Path to file containing DCGM fields to collect.
> +      '';
> +    };
> +    address = mkOption {
> +      type = types.str;
> +      default = "localhost";
> +      description = lib.mdDoc ''
> +        Address of listening http server.

nit:
```suggestion
        Address of listening HTTP server.
```
