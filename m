From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Cinnamon 5.6
Date: Fri, 18 Nov 2022 12:05:06 +0000
Message-ID: <201328.rc1026359176@nixpkgs.nixlore.dev>
In-Reply-To: <201328.patch.c6e57ec126c6@nixpkgs.nixlore.dev>
References: <201328@nixpkgs.nixlore.dev> <201328.patch.c6e57ec126c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201328#discussion_r1026359176
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
> @@ -149,26 +151,16 @@ stdenv.mkDerivation rec {
>  
>      sed "s|/usr/share/sounds|/run/current-system/sw/share/sounds|g" -i ./files/usr/share/cinnamon/cinnamon-settings/bin/SettingsWidgets.py
>  
> -    sed "s|/usr/bin/upload-system-info|${xapp}/bin/upload-system-info|g" -i ./files/usr/share/cinnamon/cinnamon-settings/modules/cs_info.py

why are those getting removed?
