From: "0x715C" <0x715C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lapce segfaults when opening a file or folder
Date: Wed, 21 Sep 2022 00:59:49 +0000
Message-ID: <191563.c1253069613@nixpkgs.nixlore.dev>
In-Reply-To: <191563@nixpkgs.nixlore.dev>
References: <191563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191563#issuecomment-1253069613
X-GitHub-Login: 0x715C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I have now as a [flake](https://gist.github.com/0x715C/64f2ab39a56172d34541caa01db022b4).
I added gsettings-desktop-schemas, gdk-pixbuf, librsvg, gobject-introspection, hicolor-icon-theme and wrapGAppsHook to nativeBuildInputs.
Not sure if these are all needed, but I just figured I'd throw a kitchen at it.
