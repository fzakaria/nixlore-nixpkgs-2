From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add module for opensnitch
Date: Thu, 05 Aug 2021 20:45:30 +0000
Message-ID: <132319.rc683775025@nixpkgs.nixlore.dev>
In-Reply-To: <132319.rc680939181@nixpkgs.nixlore.dev>
References: <132319@nixpkgs.nixlore.dev> <132319.rc680939181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132319#discussion_r683775025
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +{
> +
> +  options = {
> +    services.opensnitch = with lib; {
> +      enable = mkEnableOption "opensnitch";
> +
> +      uiConfig = mkOption {

I agree this naming might be not the best. But this config is not for the main opensnitchd daemon but is used by the client application opensnitch-ui ...

Maybe remove the UI part here and create a seperate PR for it?
