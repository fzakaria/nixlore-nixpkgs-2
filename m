From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.sip: 5.5.0 -> 6.1.1, pythonPackages.pyqt5: 5.15.2 -> 5.15.4, python3Packages.pyqt-builder: 1.6.0 -> 1.10.1
Date: Sat, 26 Jun 2021 20:27:59 +0000
Message-ID: <123378.rc659220380@nixpkgs.nixlore.dev>
In-Reply-To: <123378.patch.6bea03ffc39d@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev> <123378.patch.6bea03ffc39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378#discussion_r659220380
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/pyqt5-fix-dbus-mainloop-support.patch b/pkgs/development/python-modules/pyqt/pyqt5-fix-dbus-mainloop-support.patch
> @@ -1,27 +1,5 @@
> [...]
> -using pkg-config for finding dbus-python headers too.
> -
> -Additionally, the build system also tries to install the dbus support module
> -to dbus-python tree. Often, it is possible to handle this in pkgconfig as well [1]
> -but unfortunately, dbus-python does not export the moduledir in its pc file
> -so I have decided to solve this with an extra configure flag.
> -
> -[1]: https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/

It would be nice to preserve this explanation.
