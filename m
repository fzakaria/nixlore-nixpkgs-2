From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Tue, 07 Sep 2021 22:38:21 +0000
Message-ID: <136233.rc703899643@nixpkgs.nixlore.dev>
In-Reply-To: <136233.patch.1f934dad304e@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.patch.1f934dad304e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r703899643
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/owncast.nix b/nixos/modules/services/misc/owncast.nix
> @@ -0,0 +1,100 @@
> +{ lib, pkgs, config, ... }:
> +with lib;
> +let cfg = config.services.owncast;
> +in {
> +
> +  options.services.owncast = {
> +
> +    enable = mkEnableOption "Whether to enable owncast";

The "Whether to enable" text is already included by `mkEnableOption` so you can remove please.
