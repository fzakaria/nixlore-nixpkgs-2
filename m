From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop from nixos-unstable can't open links
Date: Thu, 22 Apr 2021 16:51:17 +0000
Message-ID: <120228.c825012628@nixpkgs.nixlore.dev>
In-Reply-To: <120228@nixpkgs.nixlore.dev>
References: <120228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120228#issuecomment-825012628
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try literally `gio open "$1"`? Maybe that's the problem although it would be weird.

I tried `gio open "$1"` and `gio open "\$1"`, both work (i.e., don't crash). This also seems to be the same `gio` that is called through `element-desktop` -> `xdg-open` -> `gio` (`/nix/store/kds86w7lff84iqc73376x7w4v1sbprna-glib-2.64.6-bin/bin/gio`).
