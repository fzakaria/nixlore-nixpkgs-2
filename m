From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanata: init
Date: Mon, 25 Jul 2022 12:51:50 +0000
Message-ID: <182756.rc928848341@nixpkgs.nixlore.dev>
In-Reply-To: <182756.patch.b6617bb59438@nixpkgs.nixlore.dev>
References: <182756@nixpkgs.nixlore.dev> <182756.patch.b6617bb59438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182756#discussion_r928848341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/kanata.nix b/nixos/modules/services/hardware/kanata.nix
> @@ -0,0 +1,173 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  inherit (builtins) any attrValues concatStringsSep listToAttrs;
> +  inherit (lib) mkEnableOption mkOption trivial types;

```suggestion
```
just use ``with lib;``
