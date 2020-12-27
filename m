From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak qt5.full, add qt3d, qtgamepad, qtremoteobjects
Date: Sun, 27 Dec 2020 08:39:23 +0000
Message-ID: <102490.rc549083842@nixpkgs.nixlore.dev>
In-Reply-To: <102490.patch.a9953c012777@nixpkgs.nixlore.dev>
References: <102490@nixpkgs.nixlore.dev> <102490.patch.a9953c012777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102490#discussion_r549083842
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/rocs.nix b/pkgs/applications/kde/rocs.nix
> @@ -1,7 +1,7 @@
>  {
>    mkDerivation, lib,
>    extra-cmake-modules, boost,
> -  qtbase, qtscript, qtquickcontrols, qtwebkit, qtxmlpatterns, grantlee,
> +  qtbase, qtscript, qtquickcontrols, qtxmlpatterns, grantlee,

Nit: The changes in `kdeApplications: remove qtwebkit dependency` IMO should be split to 3 - each change for each package.
