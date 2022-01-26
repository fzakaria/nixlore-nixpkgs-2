From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Shell is slow to start
Date: Wed, 26 Jan 2022 13:27:42 +0000
Message-ID: <156830.c1022196732@nixpkgs.nixlore.dev>
In-Reply-To: <156830@nixpkgs.nixlore.dev>
References: <156830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156830#issuecomment-1022196732
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would start by [installing debug symbols](https://nixos.wiki/wiki/Debug_Symbols#NixOS) and opening issue for the crashes. Then I would try disabling bunch of the services like gamemoded, syncthing, otd-daemon, openrazer-daemon, and whatever else you can and see if it changed anything. [`systemd-analyze`](https://www.freedesktop.org/software/systemd/man/systemd-analyze.html) might also be an useful tool.
