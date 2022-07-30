From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Sat, 30 Jul 2022 16:19:33 +0000
Message-ID: <167388.rc933854224@nixpkgs.nixlore.dev>
In-Reply-To: <167388.rc933483478@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.rc933483478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933854224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/logiops/default.nix b/nixos/modules/hardware/logiops/default.nix
> @@ -0,0 +1,79 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.logiops;
> +  renderedConfig =
> +    (pkgs.formats.libconfig { }).generate "logid.cfg" cfg.settings;

because nixpkgs-fmt is not black and won't change long lines back.
