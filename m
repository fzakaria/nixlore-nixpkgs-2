From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtdatavis3d: init module
Date: Mon, 24 Apr 2023 16:23:48 +0000
Message-ID: <224356.rc1175525844@nixpkgs.nixlore.dev>
In-Reply-To: <224356.rc1174664565@nixpkgs.nixlore.dev>
References: <224356@nixpkgs.nixlore.dev> <224356.rc1174664565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224356#discussion_r1175525844
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -202,11 +203,11 @@ let
> [...]
>        env = callPackage ../qt-env.nix {};
>        full = env "qt-full-${qtbase.version}" ([
> -        qt3d qtcharts qtconnectivity qtdeclarative qtdoc qtgraphicaleffects
> -        qtimageformats qtlocation qtmultimedia qtquickcontrols qtquickcontrols2
> -        qtscript qtsensors qtserialport qtsvg qttools qttranslations
> -        qtvirtualkeyboard qtwebchannel qtwebengine qtwebkit qtwebsockets
> -        qtwebview qtx11extras qtxmlpatterns qtlottie
> +        qt3d qtcharts qtconnectivity qtdatavis3d qtdeclarative qtdoc

I can't judge about "full or not", but I undid the reflow to reduce the diff.
