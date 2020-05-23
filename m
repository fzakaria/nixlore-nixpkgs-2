From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv crashes with scripts using luasocket
Date: Sat, 23 May 2020 07:35:54 +0000
Message-ID: <88584.c633001675@nixpkgs.nixlore.dev>
In-Reply-To: <88584@nixpkgs.nixlore.dev>
References: <88584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88584#issuecomment-633001675
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an upstream bug: using libraries with conflicting symbols.

In fact, I have Googled it and got this:

https://github.com/mpv-player/mpv/issues/2009
