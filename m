From: "timlinux" <timlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: QGIS
Date: Thu, 10 Aug 2023 22:42:47 +0000
Message-ID: <248239.c1674018051@nixpkgs.nixlore.dev>
In-Reply-To: <248239@nixpkgs.nixlore.dev>
References: <248239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248239#issuecomment-1674018051
X-GitHub-Login: timlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another [nugget](https://discourse.nixos.org/t/python-qt-qpa-plugin-could-not-find-xcb/8862/3) (which you will see is commented out in unwrapped.nix) is to add

``
QT_QPA_PLATFORM_PLUGIN_PATH="${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.versi    on}/plugins/platforms";
``
To the environment, though I am still unsure how to do that,
