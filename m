From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openrazer daemon stopped working
Date: Mon, 13 Jul 2020 16:20:23 +0000
Message-ID: <92959.c657656301@nixpkgs.nixlore.dev>
In-Reply-To: <92959@nixpkgs.nixlore.dev>
References: <92959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92959#issuecomment-657656301
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I haven't been able to pin down the cause entirely, but it seems to work fine in XMonad, even without `services.dbus.socketActivated`.
XMonad is pretty barebones, and it doesn't enable too much implicitly, to my knowledge.

If it is something that is activated by chance, I'm not sure what it might be, but am happy to add whatever if we can determine what the missing option is.
