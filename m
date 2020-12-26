From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak qt5.full, add qt3d, qtgamepad, qtremoteobjects
Date: Sat, 26 Dec 2020 16:46:00 +0000
Message-ID: <102490.rc549009945@nixpkgs.nixlore.dev>
In-Reply-To: <102490.patch.d1a08b338ba9@nixpkgs.nixlore.dev>
References: <102490@nixpkgs.nixlore.dev> <102490.patch.d1a08b338ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102490#discussion_r549009945
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -199,11 +201,11 @@ let
> [...]
> -        qtscript qtsensors qtserialport qtsvg qttools qttranslations
> -        qtvirtualkeyboard qtwebchannel qtwebengine qtwebkit qtwebsockets
> -        qtwebview qtx11extras qtxmlpatterns
> +        qt3d qtcharts qtconnectivity qtdeclarative qtdoc qtgamepad
> +        qtgraphicaleffects qtimageformats qtlocation qtmultimedia
> +        qtquickcontrols qtquickcontrols2 qtremoteobjects qtscript qtsensors
> +        qtserialport qtsvg qttools qttranslations qtvirtualkeyboard qtwebchannel
> +        qtwebengine qtwebkit qtwebsockets qtwebview qtx11extras qtxmlpatterns

Nit: It'd be nice if the diff was cleaner and would only include the added modules.
