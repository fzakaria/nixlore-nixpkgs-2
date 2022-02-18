From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Software is broken on master
Date: Fri, 18 Feb 2022 10:17:52 +0000
Message-ID: <160530.c1044278255@nixpkgs.nixlore.dev>
In-Reply-To: <160530@nixpkgs.nixlore.dev>
References: <160530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160530#issuecomment-1044278255
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that it actually works, but due to the gnome-software daemon being autostarted, it did unexpected things. If you close it manually then it works perfectly. The error ("assertion failed") did look like a fatal bug, and one that isn't supposed to happen, even with mix-and-match. So I opened an issue.

> why do you want to mix-and-match

This was for experimenting with a newer version to see if a bug has been fixed.

> why do you expect that to work?

Because why not! While GNOME Settings is pretty dependent on the version of the many gnome settings daemons, I wouldn't expect GNOME Software to be. I think I've even seen GNOME Software working on non-GNOME?

My mistake though, as it actually works, closing.
