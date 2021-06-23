From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.sip: 5.5.0 -> 6.1.1, pythonPackages.pyqt5: 5.15.2 -> 5.15.4, python3Packages.pyqt-builder: 1.6.0 -> 1.10.1
Date: Wed, 23 Jun 2021 11:56:37 +0000
Message-ID: <123378.c866772949@nixpkgs.nixlore.dev>
In-Reply-To: <123378@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378#issuecomment-866772949
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we still want to support Python 2? It would simplify our expression for PyQt5 a lot if we don't.

Indeed it would. There is an [old hplip version](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/drivers/hplip/3.18.5.nix) that uses python2-pyqt5, but I don't know the reason for keeping that version and whether it is maintained.
