From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/overseerr: init at 1.32.5
Date: Wed, 29 Nov 2023 23:28:30 +0000
Message-ID: <232915.rc1409987029@nixpkgs.nixlore.dev>
In-Reply-To: <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
References: <232915@nixpkgs.nixlore.dev> <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232915#discussion_r1409987029
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/overseerr.nix b/nixos/modules/services/misc/overseerr.nix
> @@ -0,0 +1,62 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +let
> +  cfg = config.services.overseerr;
> +in
> +{
> +  meta.maintainers = [ ];

If you end up adding yourself as maintainer for the package, it would be cool if you added yourself as maintainer here as well
