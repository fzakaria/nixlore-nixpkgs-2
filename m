From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: update config to match new schema, update package and fix update script
Date: Tue, 07 Nov 2023 19:36:30 +0000
Message-ID: <247828.rc1385461328@nixpkgs.nixlore.dev>
In-Reply-To: <247828.rc1303215248@nixpkgs.nixlore.dev>
References: <247828@nixpkgs.nixlore.dev> <247828.rc1303215248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247828#discussion_r1385461328
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -12,23 +13,18 @@ let
> [...]
> -
> -  imports =
> -    let cfgPath = [ "services" "adguardhome" ];
> -    in
> -    [
> -      (mkRenamedOptionModuleWith { sinceRelease = 2211; from = cfgPath ++ [ "host" ]; to = cfgPath ++ [ "settings" "bind_host" ]; })
> -      (mkRenamedOptionModuleWith { sinceRelease = 2211; from = cfgPath ++ [ "port" ]; to = cfgPath ++ [ "settings" "bind_port" ]; })
> -    ];

I've added this.
