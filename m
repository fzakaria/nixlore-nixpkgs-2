From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyseerr: init
Date: Mon, 13 Feb 2023 08:39:26 +0000
Message-ID: <216100.rc1104141895@nixpkgs.nixlore.dev>
In-Reply-To: <216100.rc1104137298@nixpkgs.nixlore.dev>
References: <216100@nixpkgs.nixlore.dev> <216100.rc1104137298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216100#discussion_r1104141895
X-GitHub-Login: pennae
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

unfortunately that has been broken for quite a while :( but that shouldn't discourage anyone! knowing who's responsible is good even if ofborg doesn't catch it.
