From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5.qt3d: build failure on x86_64-linux as of `fc5eb7ea28b`
Date: Sun, 15 Jan 2023 02:24:32 +0000
Message-ID: <210801.c1383030290@nixpkgs.nixlore.dev>
In-Reply-To: <210801@nixpkgs.nixlore.dev>
References: <210801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210801#issuecomment-1383030290
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These qt modules currently include submodules:

https://invent.kde.org/qt/qt/qt3d/-/tree/kde/5.15
https://invent.kde.org/qt/qt/qtdeclarative/-/tree/kde/5.15
https://invent.kde.org/qt/qt/qtlocation/-/tree/kde/5.15
https://invent.kde.org/qt/qt/qtquick3d/-/tree/kde/5.15
https://invent.kde.org/qt/qt/qtxmlpatterns/-/tree/kde/5.15
