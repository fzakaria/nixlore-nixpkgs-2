From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No tray icon for electron apps in swaywm.
Date: Sat, 18 Jul 2020 23:18:17 +0000
Message-ID: <90329.c660556263@nixpkgs.nixlore.dev>
In-Reply-To: <90329@nixpkgs.nixlore.dev>
References: <90329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90329#issuecomment-660556263
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discord's lack of a tray icon should have been fixed with https://github.com/NixOS/nixpkgs/pull/91375

riot-desktop, in my testing, shows a tray icon with the current nixpkgs.

Interestingly, https://github.com/NixOS/nixpkgs/pull/73058 claims it may be necessary to fix riot-desktop, but in practice that doesn't seem to be the case.

Note, I'm just testing with xmonad / X11, not sway/wayland, so it's possible there's something more to this issue.
Does it still repro for you?
If it does, can you see if #73058 has any bearing on it?
