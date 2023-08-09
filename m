From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgnomeplatform: Backport cursor fix for Qt6 apps
Date: Wed, 09 Aug 2023 02:41:01 +0000
Message-ID: <248053.c1670570605@nixpkgs.nixlore.dev>
In-Reply-To: <248053@nixpkgs.nixlore.dev>
References: <248053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248053#issuecomment-1670570605
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grepped all usage of `cursorThemeChanged`.

(I have some interest to actually land this PR after doing more testing, with https://github.com/NixOS/nixpkgs/pull/245166#issuecomment-1670562575 I think this eventually will be abandoned anyway :woman_shrugging:)

Edit: Tested a matrix of GNOME Xorg, GNOME Wayland, Pantheon / Qt5, Qt6
