From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fvwm3: init at 1.0.4
Date: Fri, 29 Jul 2022 00:39:07 +0000
Message-ID: <183209.rc932777266@nixpkgs.nixlore.dev>
In-Reply-To: <183209.rc932283092@nixpkgs.nixlore.dev>
References: <183209@nixpkgs.nixlore.dev> <183209.rc932283092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183209#discussion_r932777266
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/fvwm2.nix b/nixos/modules/services/x11/window-managers/fvwm2.nix
> @@ -3,17 +3,17 @@
> [...]
>  {
>  
>    ###### interface
>  
>    options = {
> -    services.xserver.windowManager.fvwm = {
> -      enable = mkEnableOption "Fvwm window manager";
> +    services.xserver.windowManager.fvwm2 = {

Ideally yes. However I will make an alias for it.
