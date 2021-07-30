From: "juliosueiras" <juliosueiras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Fri, 30 Jul 2021 19:01:44 +0000
Message-ID: <132082.rc680160499@nixpkgs.nixlore.dev>
In-Reply-To: <132082.rc680116844@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.rc680116844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r680160499
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,79 @@
> [...]
> +let
> +  cfg = config.services.nordvpn;
> +in {
> +  options = {
> +    services.nordvpn = {
> +      enable = mkEnableOption "nordvpn";
> +
> +      package = mkOption {

my understanding is that is good to provide a cfg.package to allow swapping packages
