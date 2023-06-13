From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "roy" fetchurl mirror:// is no more
Date: Tue, 13 Jun 2023 00:57:15 +0000
Message-ID: <231217.c1588342384@nixpkgs.nixlore.dev>
In-Reply-To: <231217@nixpkgs.nixlore.dev>
References: <231217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231217#issuecomment-1588342384
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this as well, while trying to build `dhcpcd-4.9.1.tar.xz` (I am stress-testing a new machine by building NixOS without substituters). I found a copy at a BLFS mirror: http://ftp.osuosl.org/pub/blfs/conglomeration/dhcpcd/ .

Annoyingly, some of older releases (like `dhcpcd-9.4.1`) don't have proper github releases, only tags.

`openresolv-3.12.0.tar.xz` has disappeared off the cflags.cc mirror and I can't seem to find it anywhere else. What is the correct fix for these? Doing a `fetchFromGitHub`? I might try to tackle some if I have a minute.
