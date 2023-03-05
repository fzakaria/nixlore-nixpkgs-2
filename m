From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsForQt5.qtsystems: init at unstable-2019-01-03
Date: Sun, 05 Mar 2023 19:58:20 +0000
Message-ID: <214179.c1455188452@nixpkgs.nixlore.dev>
In-Reply-To: <214179@nixpkgs.nixlore.dev>
References: <214179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214179#issuecomment-1455188452
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More of the package works like this (substitution of `QT_INSTALL_EXAMPLES` by one of the Qt hooks seems borked) and `libsForQt5.qtfeedback` (which similarly doesn't have any releases) is also packaged outside of the Qt5 infrastructure.

Moved into the `pkgs/development/libraries/qt-5` infrastructure. Haven't added it to `full` because some of the other Qt projects also don't seem to be in there, and it doesn't seem important enough to get active development or releases by the Qt company. :shrug:
