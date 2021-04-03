From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kde: link frameworkintegration to kpackage
Date: Sat, 03 Apr 2021 22:30:38 +0000
Message-ID: <118438.rc606717946@nixpkgs.nixlore.dev>
In-Reply-To: <118438.patch.9764c25a91c5@nixpkgs.nixlore.dev>
References: <118438@nixpkgs.nixlore.dev> <118438.patch.9764c25a91c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118438#discussion_r606717946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix b/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
> @@ -2,7 +2,8 @@
>    mkDerivation, lib,
>    extra-cmake-modules,
>    kbookmarks, kcompletion, kconfig, kconfigwidgets, ki18n, kiconthemes, kio,
> -  knewstuff, knotifications, kpackage, kwidgetsaddons, libXcursor, qtx11extras
> +  knewstuff, knotifications, kpackage, kwidgetsaddons, libXcursor, qtx11extras,
> +  kpackage

```suggestion
  knewstuff, knotifications, kpackage, kwidgetsaddons, libXcursor, qtx11extras
```

duplicated.
