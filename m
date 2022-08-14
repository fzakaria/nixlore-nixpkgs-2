From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapQtAppsHook wraps dylibs in macOS app bundles
Date: Sun, 14 Aug 2022 16:35:56 +0000
Message-ID: <186653.c1214411830@nixpkgs.nixlore.dev>
In-Reply-To: <186653@nixpkgs.nixlore.dev>
References: <186653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186653#issuecomment-1214411830
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 So you are saying that basically every bundle that you've checked had libraries with exec bit? Then we probably could add `! -name "*.dylib"` to https://github.com/NixOS/nixpkgs/blob/c4a0efdd5a728e20791b8d8d2f26f90ac228ee8d/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh#L86 with an appropriate comment for why this is a common case.
