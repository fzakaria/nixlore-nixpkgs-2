From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pict-rs: add module + package fixes
Date: Wed, 29 Sep 2021 14:00:14 +0000
Message-ID: <139868.rc718546077@nixpkgs.nixlore.dev>
In-Reply-To: <139868.rc718467081@nixpkgs.nixlore.dev>
References: <139868@nixpkgs.nixlore.dev> <139868.rc718467081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139868#discussion_r718546077
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pict-rs.nix b/nixos/modules/services/web-apps/pict-rs.nix
> @@ -0,0 +1,45 @@
> +{ lib, pkgs, config, ... }:
> +with lib;
> +let
> +  cfg = config.services.pict-rs;
> +in
> +{
> +  options.services.pict-rs = {
> +    enable = mkEnableOption "pict-rs server";

I usually use caddy, since it's not so used, I didn't think about mentioning it.
Adding the reverse proxy here has no particular thing to it, however you are right that it wouldn't hurt to have some documentation. Let me have a look at this tomorrow.
