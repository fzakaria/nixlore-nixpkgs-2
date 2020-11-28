From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kstars,qolibri: migrate to Qt5.15
Date: Sat, 28 Nov 2020 16:06:27 +0000
Message-ID: <104438.c735249591@nixpkgs.nixlore.dev>
In-Reply-To: <104438@nixpkgs.nixlore.dev>
References: <104438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104438#issuecomment-735249591
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this @freezeboy . As I see it, there are different changes here mixed together.

1. Migration to QT5.15
2. Adding optional deps.
3. Using `mkDerivation` instead of adding `wrapQtAppsHook`.

I think all 3 changes should be separated to 3x2 commits (to each package).
