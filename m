From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Wed, 14 Apr 2021 12:26:24 +0000
Message-ID: <119376.c819478292@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-819478292
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get
```
WARNING: QtWebEngine version mismatch - unexpected behavior might occur, please open a bug about this.
  Early version: QtWebEngine 5.15.4, Chromium 87.0.4280.144 (from PyQt)
  Real version:  QtWebEngine 5.15.3, Chromium 87.0.4280.144
```
I'm sure @The-Compiler knows what that's about.
We have a package `libsForQt5.qtwebengine` with version `5.15.3-a059e74` and a package `python3.pkgs.pyqtwebengine` (which uses the former) with version `5.15.4`.
But that seems to be the same situation as on Arch Linux: https://archlinux.org/packages/?q=qt5-webengine.
