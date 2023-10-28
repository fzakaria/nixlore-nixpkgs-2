From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: 23.7.1.1215-1 -> 23.9.1.962-1
Date: Sat, 28 Oct 2023 16:25:07 +0000
Message-ID: <249159.rc1375278905@nixpkgs.nixlore.dev>
In-Reply-To: <249159.patch.82d14369fd77@nixpkgs.nixlore.dev>
References: <249159@nixpkgs.nixlore.dev> <249159.patch.82d14369fd77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249159#discussion_r1375278905
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -108,6 +131,8 @@ stdenv.mkDerivation rec {
>      pango
>      stdenv.cc.cc.lib
>      libqt5pas
> +    qt6.qtbase
> +    qt6.wrapQtAppsHook

This should go to `nativeBuildInputs`. Also, please try to avoid double wrapping here.
