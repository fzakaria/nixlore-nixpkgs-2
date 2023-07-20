From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services/prometheus/exporters: add mysqld
Date: Thu, 20 Jul 2023 19:01:34 +0000
Message-ID: <242365.rc1269855048@nixpkgs.nixlore.dev>
In-Reply-To: <242365.patch.8981783b6071@nixpkgs.nixlore.dev>
References: <242365@nixpkgs.nixlore.dev> <242365.patch.8981783b6071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242365#discussion_r1269855048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix b/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix
> @@ -0,0 +1,60 @@
> [...]
> +    configFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      example = "/var/prometheus-mysqld-exporter.cnf";
> +      description = mdDoc ''
> +        Path to the services config file.
> +
> +        See <https://github.com/prometheus/mysqld_exporter> for more information about

```suggestion
        See <https://github.com/prometheus/mysqld_exporter#running> for more information about
```
