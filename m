From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Sat, 29 Jan 2022 21:40:31 +0000
Message-ID: <147557.c1024991444@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1024991444
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, strange...
Not sure how the current situation looks but now that @eddyb mentions it (thanks!) I remember that I had this problem once too.

Back then I didn't find an elegant solution due to the way `wrapProgram` is implemented (not sure if that's still the case) and resorted to the following hack for Telegram-Desktop:

https://github.com/NixOS/nixpkgs/blob/13f5c4c45b2b9842b5d7bcc13e33e70ca9d9256c/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix#L172-L174

There's hopefully a better alternative available.
