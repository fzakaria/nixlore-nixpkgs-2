From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microbin: add service
Date: Mon, 25 Sep 2023 14:43:38 +0000
Message-ID: <251996.rc1335994855@nixpkgs.nixlore.dev>
In-Reply-To: <251996.patch.800933011244@nixpkgs.nixlore.dev>
References: <251996@nixpkgs.nixlore.dev> <251996.patch.800933011244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251996#discussion_r1335994855
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/microbin.nix b/nixos/modules/services/web-apps/microbin.nix
> @@ -0,0 +1,99 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.microbin;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ surfaceflinger ];

By convention, `meta` tends to be placed at the bottom of files.
