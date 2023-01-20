From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modprobe: fix typo in boot.modprobeConfig.enable documentation
Date: Fri, 20 Jan 2023 12:59:28 +0000
Message-ID: <211229.rc1082499935@nixpkgs.nixlore.dev>
In-Reply-To: <211229.rc1081476495@nixpkgs.nixlore.dev>
References: <211229@nixpkgs.nixlore.dev> <211229.rc1081476495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211229#discussion_r1082499935
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
> @@ -7,7 +7,7 @@ with lib;
>    ###### interface
>  
>    options = {
> -    boot.modprobeConfig.enable = mkEnableOption (lib.mdDoc "modprobe config. This is useful for systemds like containers which do not require a kernel.") // {
> +    boot.modprobeConfig.enable = mkEnableOption (lib.mdDoc "modprobe config. This is useful for systems like containers which do not require a kernel.") // {

Thanks!
