From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wooting: update udev rules
Date: Sun, 02 Jul 2023 15:12:25 +0000
Message-ID: <225055.rc1249566859@nixpkgs.nixlore.dev>
In-Reply-To: <225055.patch.12ad49a130d7@nixpkgs.nixlore.dev>
References: <225055@nixpkgs.nixlore.dev> <225055.patch.12ad49a130d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225055#discussion_r1249566859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/wooting.nix b/nixos/modules/hardware/wooting.nix
> @@ -2,8 +2,15 @@
>  
>  with lib;
>  {
> -  options.hardware.wooting.enable =
> -    mkEnableOption (lib.mdDoc "support for Wooting keyboards");
> +  options.hardware.wooting.enable = mkOption {

Please revert this and we also don't want to activate this by default
