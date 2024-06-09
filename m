From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playerctl: add daemon service
Date: Sun, 09 Jun 2024 06:53:57 +0000
Message-ID: <200654.rc1632186943@nixpkgs.nixlore.dev>
In-Reply-To: <200654.rc1632097609@nixpkgs.nixlore.dev>
References: <200654@nixpkgs.nixlore.dev> <200654.rc1632097609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200654#discussion_r1632186943
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/playerctld.nix b/nixos/modules/services/desktops/playerctld.nix
> @@ -0,0 +1,30 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.playerctld;
> +in
> +{
> +  options.services.playerctld = {
> +    enable = mkEnableOption (lib.mdDoc "the playerctld daemon");

fixed
