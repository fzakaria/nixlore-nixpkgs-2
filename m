From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "noto-fonts-cjk: switch back to variable font"
Date: Thu, 02 Mar 2023 01:08:31 +0000
Message-ID: <205641.c1451125672@nixpkgs.nixlore.dev>
In-Reply-To: <205641@nixpkgs.nixlore.dev>
References: <205641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205641#issuecomment-1451125672
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course then there are still [the people](https://discourse.nixos.org/t/noto-fonts-cjk-font-look-too-thin-on-nixos-22-05-and-kde-plasma/19528) complaining that the OTF is too thin.

I'm on nixos-unstable and the weight of Chinese characters in Qt applications *change* frequently whenever a Qt-related update lands. Both Qt5 (KDE) and Qt6 (tdesktop) are affected. Sometimes it gets too thin, sometime too thick, sometime just right. It seems hard to find exactly what causes the change in font weights. But the weight of ASCII characters is always fine.
