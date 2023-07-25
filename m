From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6ct and qt6Packages.qtstyleplugins-kvantum are not working together
Date: Tue, 25 Jul 2023 06:54:14 +0000
Message-ID: <239909.c1649231980@nixpkgs.nixlore.dev>
In-Reply-To: <239909@nixpkgs.nixlore.dev>
References: <239909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239909#issuecomment-1649231980
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you set `QT_QPA_PLATFORMTHEME` to qt6ct, Qt 5 apps will not be themed using either qt5ct or qt6ct. If you set it to qt5ct both Qt 5 and Qt 6 app should use qt5ct and qt6ct respectively.

You shouldn't need to add qt6ct to `environment.systemPackages` either as that's already done by `qt.platformTheme = "qt5ct"`
