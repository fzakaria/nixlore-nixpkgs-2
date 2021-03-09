From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Tue, 09 Mar 2021 20:59:58 +0000
Message-ID: <115590.rc590715485@nixpkgs.nixlore.dev>
In-Reply-To: <115590.patch.c2da1d7b53b1@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.patch.c2da1d7b53b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r590715485
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iscsi/target.nix b/nixos/modules/services/networking/iscsi/target.nix
> @@ -0,0 +1,63 @@
> [...]
> +let
> +  cfg = config.services.target;
> +in
> +{
> +  ###### interface
> +  options = {
> +    services.target = with types; {
> +      enable = mkOption {

Could use mkEnableOption
