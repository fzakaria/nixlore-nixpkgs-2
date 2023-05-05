From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dde-daemon: do not create /usr/share/uadp
Date: Fri, 05 May 2023 02:23:22 +0000
Message-ID: <229924.c1535616594@nixpkgs.nixlore.dev>
In-Reply-To: <229924@nixpkgs.nixlore.dev>
References: <229924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229924#issuecomment-1535616594
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that only deepin-face(Face recognition service) calls this interface, no plans to port this:
https://github.com/linuxdeepin/deepin-face/commit/f187d4e75d7c4cf14f567bfb2eb7c5d97d81f2b8

I think we can delete this part of code directly as archlinux did
https://github.com/linuxdeepin/dde-daemon/blob/662e0f184d982ce2e3c4b76135a9fd4297102154/archlinux/PKGBUILD#L35-L36

upd:
https://github.com/archlinux/svntogit-community/blob/packages/deepin-daemon/trunk/PKGBUILD
archlinux no longer removes this module...
