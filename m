From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Fri, 06 Aug 2021 07:09:24 +0000
Message-ID: <130827.rc683999735@nixpkgs.nixlore.dev>
In-Reply-To: <130827.rc683898818@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev> <130827.rc683898818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#discussion_r683999735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -46,22 +46,33 @@ in mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ pkg-config cmake ninja python3 wrapGAppsHook wrapQtAppsHook removeReferencesTo ];
> +  nativeBuildInputs = [
> +    pkg-config cmake ninja python3 wrapGAppsHook wrapQtAppsHook
> +    extra-cmake-modules
> +  ];
>  
>    buildInputs = [
>      qtbase qtimageformats gtk3 libsForQt5.kwayland libsForQt5.libdbusmenu lz4 xxHash

Doing a PR with the fixes.
