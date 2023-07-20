From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services/prometheus/exporters: add mysqld
Date: Thu, 20 Jul 2023 19:00:09 +0000
Message-ID: <242365.rc1269853915@nixpkgs.nixlore.dev>
In-Reply-To: <242365.patch.8981783b6071@nixpkgs.nixlore.dev>
References: <242365@nixpkgs.nixlore.dev> <242365.patch.8981783b6071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242365#discussion_r1269853915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix b/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix
> @@ -0,0 +1,60 @@
> +{ config, lib, pkgs, options }: let
> +  cfg = config.services.prometheus.exporters.mysqld;
> +  inherit (lib) types mkOption mdDoc mkIf mkForce cli concatStringsSep
> +                optionalString escapeShellArgs;

```suggestion
{ config, lib, pkgs, options }:
let
  cfg = config.services.prometheus.exporters.mysqld;
  inherit (lib) types mkOption mdDoc mkIf mkForce cli concatStringsSep optionalString escapeShellArgs;
```
