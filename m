From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyseerr: init
Date: Mon, 13 Feb 2023 08:34:34 +0000
Message-ID: <216100.rc1104137298@nixpkgs.nixlore.dev>
In-Reply-To: <216100.patch.5889d8a28413@nixpkgs.nixlore.dev>
References: <216100@nixpkgs.nixlore.dev> <216100.patch.5889d8a28413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216100#discussion_r1104137298
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyseerr.nix b/nixos/modules/services/misc/jellyseerr.nix
> @@ -0,0 +1,68 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +let
> +  cfg = config.services.jellyseerr;
> +in
> +{
> +  options = {

You can add yourself as maintainer for this module, this way you'll get pinged for future PR regarding this module.

```suggestion
  meta.maintainers = [ lib.maintainers.camillemndn ];

  options = {
```
