From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Sun, 29 Jan 2023 08:43:39 +0000
Message-ID: <212282.c1407600719@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#issuecomment-1407600719
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There's overlap in part of the implementation, but they are different subjects.

The overlapped part is now `testers.hasPkgConfigModule`.

> json

Done.

@ofborg build tests.testers.hasPkgConfigModule
@ofborg build tests.pkg-config.defaultPkgConfigPackages.ncurses
@ofborg build defaultPkgConfigPackages.libpng
