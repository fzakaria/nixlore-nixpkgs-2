From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyseerr: init
Date: Mon, 13 Feb 2023 08:19:09 +0000
Message-ID: <216100.rc1104122937@nixpkgs.nixlore.dev>
In-Reply-To: <216100.patch.5889d8a28413@nixpkgs.nixlore.dev>
References: <216100@nixpkgs.nixlore.dev> <216100.patch.5889d8a28413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216100#discussion_r1104122937
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyseerr.nix b/nixos/modules/services/misc/jellyseerr.nix
> @@ -0,0 +1,68 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.jellyseerr;
> +in
> +{
> +  options = {
> +    services.jellyseerr = {
> +      enable = mkEnableOption (mdDoc ''Whether to enable Jellyseerr, a requests manager for Jellyfin.'');

```suggestion
      enable = mkEnableOption (mdDoc ''Jellyseerr, a requests manager for Jellyfin'');
```
mkEnableOption adds the rest.
