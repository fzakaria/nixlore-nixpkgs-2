From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: murmur: skip build qt5 libraries
Date: Tue, 25 Aug 2020 20:36:35 +0000
Message-ID: <96305.c680256822@nixpkgs.nixlore.dev>
In-Reply-To: <96305@nixpkgs.nixlore.dev>
References: <96305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96305#issuecomment-680256822
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I building the murmur package, then the qt5 libraries are downloaded for its building. The murmur server does not use them.
If the qt5 libraries are not found at `cache.nixos.org`, they start buildied locally.
```
nix build -f ./default.nix murmur
[1/0/4 built] building qtquickcontrols-5.14.2 (buildPhase): /nix/store/jd400l0y85igavsj0q4jj6c76d8vn7j8-qtdeclarative-5.14.2-dev/bin/qmlcachegen -o ../../qml/QtQuick/Controls/Sta
```
