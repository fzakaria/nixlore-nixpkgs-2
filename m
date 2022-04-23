From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Sat, 23 Apr 2022 16:22:56 +0000
Message-ID: <169447.c1107529523@nixpkgs.nixlore.dev>
In-Reply-To: <169447@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#issuecomment-1107529523
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found the solution. You need to have `libsForQt5.qt5.qtwayland` installed for it to work on xwayland.

I did some more testing and it turns out that it's just a Sway issue. On GNOME everything works and on Sway it only works with `nix-env -iA nixos.libsForQt5.qt5.qtwayland`.
