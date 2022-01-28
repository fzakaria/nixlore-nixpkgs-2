From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: add desktop icon
Date: Fri, 28 Jan 2022 16:49:53 +0000
Message-ID: <156285.rc794681042@nixpkgs.nixlore.dev>
In-Reply-To: <156285.rc794064363@nixpkgs.nixlore.dev>
References: <156285@nixpkgs.nixlore.dev> <156285.rc794064363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156285#discussion_r794681042
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
> @@ -25,6 +25,9 @@ mkDerivation rec {
>  
>      mkdir -p $out/etc/udev/rules.d
>      cp 60-openrgb.rules $out/etc/udev/rules.d
> +    
> +    install -Dm444 -t "$out/share/applications" qt/OpenRGB.desktop
> +    install -Dm444 -t "$out/share/icons/hicolor/128x128/apps" qt/OpenRGB.png

Should be fine now: https://github.com/NixOS/nixpkgs/runs/4983610330?check_suite_focus=true

Thanks!
