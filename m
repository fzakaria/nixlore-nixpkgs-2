From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Fri, 29 Jul 2022 18:23:58 +0000
Message-ID: <167388.rc933521827@nixpkgs.nixlore.dev>
In-Reply-To: <167388.rc933483478@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.rc933483478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933521827
X-GitHub-Login: ckiee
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

nixpkgs-fmt doesn't change this and it *is* a long line. Why?
