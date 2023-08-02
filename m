From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsa-scarlett-gui: fix postInstall indentation, change to not use pname in substituion
Date: Wed, 02 Aug 2023 14:16:46 +0000
Message-ID: <246636.rc1281973900@nixpkgs.nixlore.dev>
In-Reply-To: <246636.rc1281964868@nixpkgs.nixlore.dev>
References: <246636@nixpkgs.nixlore.dev> <246636.rc1281964868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246636#discussion_r1281973900
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/alsa-scarlett-gui/default.nix b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
> @@ -25,8 +25,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config wrapGAppsHook4 ];
>    buildInputs = [ gtk4 alsa-lib ];
>    postInstall = ''
> -      substituteInPlace $out/share/applications/vu.b4.${pname}.desktop \
> -        --replace "Exec=/bin/alsa-scarlett-gui" "Exec=$out/bin/${pname}"
> +    substituteInPlace $out/share/applications/vu.b4.${pname}.desktop \

Wasn't sure if you only meant in search/replace of everywhere - thank ✌🏻
