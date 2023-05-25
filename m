From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Thu, 25 May 2023 19:24:51 +0000
Message-ID: <233648.rc1205924331@nixpkgs.nixlore.dev>
In-Reply-To: <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1205924331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -0,0 +1,207 @@
> [...]
> +  settingsFormat = pkgs.formats.yaml {};
> +in {
> +  options.services.slskd = with lib; with types; {
> +    enable = mkEnableOption "enable slskd";
> +
> +    enableLogrotate = mkEnableOption "enable an unit and timer that will logrotate /var/slskd/logs";
> +
> +    package = mkOption {

Please use mkPackageOption
