From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Cinnamon 5.6
Date: Fri, 18 Nov 2022 12:05:44 +0000
Message-ID: <201328.rc1026359644@nixpkgs.nixlore.dev>
In-Reply-To: <201328.rc1026359176@nixpkgs.nixlore.dev>
References: <201328@nixpkgs.nixlore.dev> <201328.rc1026359176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201328#discussion_r1026359644
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
> @@ -149,26 +151,16 @@ stdenv.mkDerivation rec {
>  
>      sed "s|/usr/share/sounds|/run/current-system/sw/share/sounds|g" -i ./files/usr/share/cinnamon/cinnamon-settings/bin/SettingsWidgets.py
>  
> -    sed "s|/usr/bin/upload-system-info|${xapp}/bin/upload-system-info|g" -i ./files/usr/share/cinnamon/cinnamon-settings/modules/cs_info.py

https://github.com/linuxmint/cinnamon/pull/11244 (the commit message in dabf6afa289d5698402b2d5de8f62b31683a45b4 talks a little bit about the change)
