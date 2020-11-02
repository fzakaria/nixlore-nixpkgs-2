From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak qt5.full, add qt3d, qtgamepad, qtremoteobjects
Date: Mon, 02 Nov 2020 18:56:47 +0000
Message-ID: <102490.rc516189313@nixpkgs.nixlore.dev>
In-Reply-To: <102490.rc516087826@nixpkgs.nixlore.dev>
References: <102490@nixpkgs.nixlore.dev> <102490.rc516087826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102490#discussion_r516189313
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -141,19 +127,18 @@ let
>        qtwebchannel = callPackage ../modules/qtwebchannel.nix {};
>        qtwebengine = callPackage ../modules/qtwebengine.nix {};
>        qtwebglplugin = callPackage ../modules/qtwebglplugin.nix {};
> -      qtwebkit = callPackage ../modules/qtwebkit.nix {};

I don't understand what you mean.
