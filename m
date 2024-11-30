From: "milanglacier" <milanglacier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add optional support for XOAUTH2 authentication method
Date: Sat, 30 Nov 2024 08:05:46 +0000
Message-ID: <235148.c2508879744@nixpkgs.nixlore.dev>
In-Reply-To: <235148@nixpkgs.nixlore.dev>
References: <235148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235148#issuecomment-2508879744
X-GitHub-Login: milanglacier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

debian has a module named `libsasl2-modules-kdexoauth2`, a part of `libkgapi` which implements the `xoauth2` support for libsasl2l. And I was able to run mbsync with both `xoauth2` and other encryption method (say `plain`) on debian.

If cyrus-sasl-xoauth2 is no longer maintained, is it possible to migrate to KDE's implementation (since it is only a small module of a large repo (https://invent.kde.org/pim/libkgapi)? And any concerns on the packaging process we should notice? I am new to nixos but willing to give it a try for packaging the KDE's libsasl2 module (if that is possible...)
