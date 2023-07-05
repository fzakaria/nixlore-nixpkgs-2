From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 05 Jul 2023 13:51:45 +0000
Message-ID: <201562.rc1253143143@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1029425537@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1029425537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1253143143
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/default.nix b/nixos/modules/services/monitoring/osquery/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  cfg = config.services.osquery;
> +  flags = import ./flags.nix { inherit cfg lib pkgs; };
> +in
> +{
> +  options.services.osquery = {
> +    enable = mkEnableOption (mdDoc "osqueryd daemon");
> +
> +    config = mkOption {

It now `settings`.
