From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oddjob: init at 0.34.7
Date: Fri, 07 Jul 2023 20:59:31 +0000
Message-ID: <241974.rc1256468902@nixpkgs.nixlore.dev>
In-Reply-To: <241974@nixpkgs.nixlore.dev>
References: <241974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241974#discussion_r1256468902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/oddjobd.nix b/nixos/modules/services/admin/oddjobd.nix
> @@ -0,0 +1,40 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.oddjobd;
> +in
> +{
> +  options.services.oddjobd = {
> +    enable = mkOption {

and lib.mkEnableOption here
