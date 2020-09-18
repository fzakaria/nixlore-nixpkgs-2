From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: default to qt514
Date: Fri, 18 Sep 2020 10:21:38 +0000
Message-ID: <98115.c694786592@nixpkgs.nixlore.dev>
In-Reply-To: <98115@nixpkgs.nixlore.dev>
References: <98115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98115#issuecomment-694786592
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh The override doesn't seem to work for me at all (this is on current master):
```
$ nix repl .
nix-repl> python38Packages.pyqt5.buildInputs
[ «derivation /nix/store/sgkk9zpr8ans81f0g5wpi5y6yy0inq1s-dbus-1.12.20.drv»
  «derivation /nix/store/2i6wvm2jqw83qq7rcsh7acdkyisdc3bw-qtbase-5.15.0.drv»
  «derivation /nix/store/q0fg5km866036a1y86rw4bp572v7pwyx-qtsvg-5.15.0.drv»
  «derivation /nix/store/wa02900pzn8q4ylkpkzyh1bsbzgfbv6r-qtdeclarative-5.15.0.drv» ]

nix-repl> python38Packages.shiboken2.buildInputs
[ «derivation /nix/store/qfkak7qkx2cgwqrs9qy275dxfd501c5z-clang-7.1.0.drv»
  «derivation /nix/store/xy9dx0qx4gcnph7bz0g6d616ls5vm0j6-python3-3.8.5.drv»
  «derivation /nix/store/2i6wvm2jqw83qq7rcsh7acdkyisdc3bw-qtbase-5.15.0.drv»
  «derivation /nix/store/2kdzq789vahilya85jbwd1dipazvnx9g-qtxmlpatterns-5.15.0.drv» ]
```
