From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Sun, 06 Feb 2022 19:04:30 +0000
Message-ID: <157959.c1030893572@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1030893572
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not like moving an attribute somewhere else, this is removing a **still working** package, which users may depend on.

I have tried to compile lilyterm without python2 dependency. Nonetheless, It is not working (because GTK2 dependency).
"Still working" does not apply here.

> It isn't fair to say that in unstable everything goes. Or else we might as well randomize attribute names every few weeks to keep users on their toes.

As far as I remember it does not apply because, well, there is a policy to make them have the same name.

> If there had been a warning/grace period for a full release, maintainers could have taken a look, and in this particular instance, fix the packaging.

Technically the maintainers were called; however by any reason Profpatsch was not called or did not notice.

Indeed I removed evilvte by myself, because it was old and unmaintained and with security breaches.
