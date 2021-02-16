From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add support for disabling plugins
Date: Tue, 16 Feb 2021 03:19:23 +0000
Message-ID: <112493.rc576525154@nixpkgs.nixlore.dev>
In-Reply-To: <112493.rc574305522@nixpkgs.nixlore.dev>
References: <112493@nixpkgs.nixlore.dev> <112493.rc574305522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112493#discussion_r576525154
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -1,12 +1,34 @@
>  { config, lib, pkgs, ... }:
> -
> -with lib;
> -
>  let
>    cfg = config.hardware.bluetooth;
> -  bluez-bluetooth = cfg.package;
> +  package = getBin cfg.package;

Fair point.
