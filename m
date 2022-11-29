From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add wait-online.enable option
Date: Tue, 29 Nov 2022 09:10:43 +0000
Message-ID: <202956.rc1034479656@nixpkgs.nixlore.dev>
In-Reply-To: <202956.patch.51b5602b458f@nixpkgs.nixlore.dev>
References: <202956@nixpkgs.nixlore.dev> <202956.patch.51b5602b458f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202956#discussion_r1034479656
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1900,6 +1900,9 @@ in
>      };
>  
>      systemd.network.wait-online = {
> +      enable = mkEnableOption (lib.mdDoc "systemd-networkd-wait-online") // {

Can you add some description here, describing when one wants to set this option, similar to how it's in the PR description?
