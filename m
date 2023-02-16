From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Thu, 16 Feb 2023 07:09:57 +0000
Message-ID: <214943.c1432624102@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#issuecomment-1432624102
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed `find-qt-tool.sh` a bit

some test commands
```
NIX_DEBUG=1 bash pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh
NIX_DEBUG=1 bash pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh nix
NIX_DEBUG=1 bash pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh nix bin
NIX_DEBUG=1 bash pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh nix bin asdf
NIX_DEBUG=1 bash pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh nix asdf
NIX_DEBUG=1 QMAKEPATH=/run/current-system/sw bash pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh nix asdf
NIX_DEBUG=1 QMAKEPATH=/run/current-system/sw bash pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh nix bin
NIX_DEBUG=1 QMAKEPATH=/run/current-system/sw bash pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh nix bin
NIX_DEBUG=1 QMAKEPATH=/run/current-system bash pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh nix bin
NIX_DEBUG=1 QMAKEPATH=/run/current-system bash pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh asdf asdf
NIX_DEBUG=1 QMAKEPATH=/run/current-system bash pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh path/to/asdf.exe asdf
NIX_DEBUG=1 QMAKEPATH=/run/current-system bash pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh path/to/asdf.exe /var/empty
```
