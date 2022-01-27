From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: add desktop icon
Date: Thu, 27 Jan 2022 22:45:45 +0000
Message-ID: <156285.rc794063946@nixpkgs.nixlore.dev>
In-Reply-To: <156285.rc792287658@nixpkgs.nixlore.dev>
References: <156285@nixpkgs.nixlore.dev> <156285.rc792287658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156285#discussion_r794063946
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
> @@ -26,6 +26,10 @@ mkDerivation rec {
>      mkdir -p $out/etc/udev/rules.d
>      cp 60-openrgb.rules $out/etc/udev/rules.d
>  
> +    mkdir -p "$out/share"/{applications,icons/hicolor/128x128/apps}
> +    install qt/OpenRGB.desktop "$out/share/applications/"
> +    install qt/OpenRGB.png "$out/share/icons/hicolor/128x128/apps"
> +

there's no path, but I think that's desired. The correct command name is there.
