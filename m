From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 2020-10-23 -> 2021-03-27
Date: Sat, 03 Apr 2021 09:41:48 +0000
Message-ID: <117902.c812841506@nixpkgs.nixlore.dev>
In-Reply-To: <117902@nixpkgs.nixlore.dev>
References: <117902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117902#issuecomment-812841506
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK the TLS issue is resolved now, not sure why it didn't work the first time, I'm running it the same way the top-level nyxt.

The font issue is still there, though, perhaps it needs some extra env vars or font-config to find the fonts?
It only happens with `GDK_BACKEND=wayland` but not with `GDK_BACKEND=x11`

It's not related to the local user profile, tried it in a few different ones where nyxt from the guix pack works fine, and other gtk apps work too.
