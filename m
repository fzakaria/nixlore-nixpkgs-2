From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fanout: init fanout oneshot module
Date: Mon, 24 Jul 2023 22:29:04 +0000
Message-ID: <245246.rc1272821792@nixpkgs.nixlore.dev>
In-Reply-To: <245246.patch.1f222c38d442@nixpkgs.nixlore.dev>
References: <245246@nixpkgs.nixlore.dev> <245246.patch.1f222c38d442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245246#discussion_r1272821792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fanout.nix b/nixos/modules/config/fanout.nix
> @@ -0,0 +1,50 @@
> +{ config, lib, pkgs, ... }:
> +with lib;
> +let
> +  cfg = config.services.fanout;
> +in
> +{
> +  options.services.fanout = {
> +    enable = mkEnableOption "fanout";

```suggestion
    enable = mkEnableOption (lib.mdDoc "fanout");
```
