From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram desktop does not leave an appindicator in GNOME's top bar
Date: Thu, 25 Apr 2024 20:21:56 +0000
Message-ID: <235512.c2078108542@nixpkgs.nixlore.dev>
In-Reply-To: <235512@nixpkgs.nixlore.dev>
References: <235512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235512#issuecomment-2078108542
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guoard I'm experiencing the same - the media viewer issue seems to be related to a regression in Qt6-wayland.

Found this on the ArchLinux forum:

https://gitlab.archlinux.org/archlinux/packaging/packages/mutter/-/issues/5

Flatpak version runs fine (both tray icon and media viewer work as expected).
