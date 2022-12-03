From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add wait-online.enable option
Date: Sat, 03 Dec 2022 03:01:27 +0000
Message-ID: <202956.rc1038669607@nixpkgs.nixlore.dev>
In-Reply-To: <202956.rc1034479656@nixpkgs.nixlore.dev>
References: <202956@nixpkgs.nixlore.dev> <202956.rc1034479656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202956#discussion_r1038669607
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1900,6 +1900,9 @@ in
>      };
>  
>      systemd.network.wait-online = {
> +      enable = mkEnableOption (lib.mdDoc "systemd-networkd-wait-online") // {

[How's this?](https://github.com/NixOS/nixpkgs/compare/e2b7e692f5a618a1593ac08c8ce4c3711e7408d2..51b5602b458f8ab2b62f397fe98dcd16b7f44135)
