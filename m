From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Wed, 09 Nov 2022 12:28:07 +0000
Message-ID: <184833.rc1017872966@nixpkgs.nixlore.dev>
In-Reply-To: <184833.rc1017146439@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev> <184833.rc1017146439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#discussion_r1017872966
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/osk-sdl.nix b/nixos/modules/system/boot/osk-sdl.nix
> @@ -0,0 +1,92 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.boot.initrd.osk-sdl;
> +in
> +{
> +  options.boot.initrd.osk-sdl = {
> +    enable = mkEnableOption (lib.mdDoc "osk-sdl in initrd") // {

Fixed.
