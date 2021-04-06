From: "higebu" <higebu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gobgpd: init at 2.26.0
Date: Tue, 06 Apr 2021 00:08:29 +0000
Message-ID: <111316.rc607403892@nixpkgs.nixlore.dev>
In-Reply-To: <111316.rc607054224@nixpkgs.nixlore.dev>
References: <111316@nixpkgs.nixlore.dev> <111316.rc607054224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111316#discussion_r607403892
X-GitHub-Login: higebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gobgpd.nix b/nixos/modules/services/networking/gobgpd.nix
> @@ -0,0 +1,73 @@
> [...]
> +let
> +  cfg = config.services.gobgpd;
> +  format = pkgs.formats.toml { };
> +in {
> +  options.services.gobgpd = {
> +    enable = mkEnableOption "Whether to enable GoBGP Routing Daemon.";
> +
> +    package = mkOption {

No. This option is not necessary. Thank you.
