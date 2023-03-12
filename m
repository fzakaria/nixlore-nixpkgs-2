From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 107.0.1418.52 -> 111.0.1661.44
Date: Sun, 12 Mar 2023 23:51:25 +0000
Message-ID: <218037.rc1133345014@nixpkgs.nixlore.dev>
In-Reply-To: <218037.rc1122244158@nixpkgs.nixlore.dev>
References: <218037@nixpkgs.nixlore.dev> <218037.rc1122244158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218037#discussion_r1133345014
X-GitHub-Login: SuperSandro2000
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

bump
