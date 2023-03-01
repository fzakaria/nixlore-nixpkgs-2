From: "JonaEnz" <JonaEnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 107.0.1418.52 -> 111.0.1661.44
Date: Wed, 01 Mar 2023 21:05:11 +0000
Message-ID: <218037.rc1122297668@nixpkgs.nixlore.dev>
In-Reply-To: <218037.rc1122244158@nixpkgs.nixlore.dev>
References: <218037@nixpkgs.nixlore.dev> <218037.rc1122244158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218037#discussion_r1122297668
X-GitHub-Login: JonaEnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
> @@ -126,10 +123,6 @@ stdenv.mkDerivation rec {
>        --set-rpath "${libPath.libGLESv2}" \
>        opt/microsoft/${shortName}/libGLESv2.so
>  
> -    patchelf \
> -      --set-rpath "${libPath.libsmartscreen}" \
> -      opt/microsoft/${shortName}/libsmartscreen.so

All channels no longer include libsmartscreen.so. Microsoft has deprecated the old version of SmartScreen around version 108.
