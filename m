From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/modules: Add timetagger service
Date: Sun, 20 Aug 2023 15:00:46 +0000
Message-ID: <250356.rc1299391852@nixpkgs.nixlore.dev>
In-Reply-To: <250356.patch.6843a398fac8@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev> <250356.patch.6843a398fac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356#discussion_r1299391852
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
> @@ -0,0 +1,80 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

```suggestion
```

https://nix.dev/recipes/best-practices#with-scopes
