From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Thu, 03 Sep 2020 17:21:56 +0000
Message-ID: <96830.rc483138394@nixpkgs.nixlore.dev>
In-Reply-To: <96830.rc481060992@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.rc481060992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483138394
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,227 @@
> +{ config, lib, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.unifi-poller;
> +
> +  configFile = pkgs.writeText "up.json" (generators.toJSON {} {

i agree, thought about it and forgot to change it 😄 thanks!
