From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mullvad-vpn: enable iproute2 config
Date: Thu, 02 Jul 2020 09:16:04 +0000
Message-ID: <91929.rc448864617@nixpkgs.nixlore.dev>
In-Reply-To: <91929.rc448841655@nixpkgs.nixlore.dev>
References: <91929@nixpkgs.nixlore.dev> <91929.rc448841655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91929#discussion_r448864617
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
> @@ -15,6 +15,8 @@ with lib;
>    config = mkIf cfg.enable {
>      boot.kernelModules = [ "tun" ];
>  
> +    networking.iproute2.enable = "true";

ahh. got k8s manifests on the mind. I'll push the fix now
