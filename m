From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: default runUsingSystemd to on
Date: Sun, 14 Aug 2022 10:16:17 +0000
Message-ID: <184163.c1214328043@nixpkgs.nixlore.dev>
In-Reply-To: <184163@nixpkgs.nixlore.dev>
References: <184163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184163#issuecomment-1214328043
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for leaving this option in. I run KDE with i3 as window manager, and this seems to no longer be supported when this option is turned on.

The specifics of this features is that you can `export KDEWM=${pkgs.i3}/bin/i3` in a script for `/share/xsessions/my-session.desktop`. This gives the beautiful combination of having KDE as desktop manager, but i3 as window manager.
