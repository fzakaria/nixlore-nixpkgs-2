From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.dbus-python: 1.2.16 -> 1.2.18
Date: Fri, 12 Nov 2021 13:19:31 +0000
Message-ID: <144095.c967112941@nixpkgs.nixlore.dev>
In-Reply-To: <144095@nixpkgs.nixlore.dev>
References: <144095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144095#issuecomment-967112941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Changes](https://dbus.freedesktop.org/doc/dbus-python/news.html#dbus-python-bindings-1-2-18-2021-07-20) look okay, except that it breaks `python2.pkgs.dbus-python`. It can be easily fixed using the following patch but not sure if we should care, especially when Python 2 support will be [removed](https://gitlab.freedesktop.org/dbus/dbus-python/-/commit/98cbe2b3ace53ef70738345548402cb4e74a4db7) in the next version anyway.

We usually only care if nixops breaks otherwise we ignore it.
