From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-fronius-exporter: init at 0.10.0
Date: Sun, 17 Nov 2024 17:55:08 +0000
Message-ID: <227865.rc1845549587@nixpkgs.nixlore.dev>
In-Reply-To: <227865.patch.d45c578c09c6@nixpkgs.nixlore.dev>
References: <227865@nixpkgs.nixlore.dev> <227865.patch.d45c578c09c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227865#discussion_r1845549587
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fronius.nix b/nixos/modules/services/monitoring/prometheus/exporters/fronius.nix
> @@ -0,0 +1,79 @@
> +{ config, lib, pkgs, options }:
> +
> +with lib;

```suggestion
```
Use `lib.` or inherit specific lib parts.
