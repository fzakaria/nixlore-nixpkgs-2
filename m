From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxlr-utility: init at 0.12.6 (fixes #243701)
Date: Sat, 19 Aug 2023 11:25:37 +0000
Message-ID: <249860.rc1299174442@nixpkgs.nixlore.dev>
In-Reply-To: <249860.rc1299168899@nixpkgs.nixlore.dev>
References: <249860@nixpkgs.nixlore.dev> <249860.rc1299168899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249860#discussion_r1299174442
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/goxlr-utility.nix b/nixos/modules/services/audio/goxlr-utility.nix
> @@ -0,0 +1,48 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.goxlr-utility;
> +in
> +
> +with lib;

Valid point, looks better now.
