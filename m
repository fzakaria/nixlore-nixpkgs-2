From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Fri, 12 Aug 2022 16:09:44 +0000
Message-ID: <185258.rc944614182@nixpkgs.nixlore.dev>
In-Reply-To: <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r944614182
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr/default.nix b/nixos/modules/services/web-apps/dolibarr/default.nix
> @@ -0,0 +1,237 @@
> [...]
> +let
> +  cfg = config.services.dolibarr;
> +  app = "dolibarr";
> +
> +  myphp = pkgs.php;
> +  version = "15.0.3";
> +  configFile = "/etc/${app}/conf.php";
> +  dolibarr = with pkgs; stdenvNoCC.mkDerivation {

A separate package should be created for dollibar listing the proper dependencies.
