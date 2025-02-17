From: "glwbr" <glwbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_'=C3=A7'_character_does_not_work_anymore_on_"US,_intl.,_wit?= =?utf-8?q?h_dead_keys"_keyboard_layout?=
Date: Mon, 17 Feb 2025 17:14:26 +0000
Message-ID: <239415.c2663701580@nixpkgs.nixlore.dev>
In-Reply-To: <239415@nixpkgs.nixlore.dev>
References: <239415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239415#issuecomment-2663701580
X-GitHub-Login: glwbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This behavior has changed; you used to be able to press Alt + Comma, but now it doesn’t work like that anymore.
> 
> Really? When has this been changed? I tried today on my system that is [2.5 months old](https://github.com/NixOS/nixpkgs/commit/a73246e2eef4c6ed172979932bc80e1404ba2d56) and if `' + c` does produce `ć` as described by the OP, `AltGr + comma` gives me `ç` as expected. I tried it with Wayland in Konsole, Firefox & Chromium, no issue (this was configured via KDE's keyboard layout settings).

I'm not sure what caused the change. If you're using flakes, maybe part of your lockfile is stuck on an older version, or perhaps your desktop environment is handling this differently? When I was using i3, it worked with AltGr as you mentioned, but now it doesn’t. This isn’t something exclusive to NixOS, though on Ubuntu, it used to work with an AltGr variation as well. I'm not sure where to look to fix this; I thought setting the XKB options would be enough.
