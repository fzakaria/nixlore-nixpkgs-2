From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 141.2 -> 142
Date: Tue, 13 Jun 2023 20:06:01 +0000
Message-ID: <218173.c1589952219@nixpkgs.nixlore.dev>
In-Reply-To: <218173@nixpkgs.nixlore.dev>
References: <218173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218173#issuecomment-1589952219
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why the bot tried to backport this to 22.11?

* This doesn't need to be backported to release-22.11 because it already was: https://github.com/NixOS/nixpkgs/pull/220024
* If release-22.11 really needs a mindustry update, it would be https://github.com/NixOS/nixpkgs/pull/225703 142 -> 143.1 and then https://github.com/NixOS/nixpkgs/pull/233553 143.1 -> 144.3
    * But release-22.11 probably doesn't need a mindustry update because 22.11 is only supported [for another two weeks](https://nixos.org/manual/nixos/stable/release-notes.html#sec-release-22.11)
* release-23.05 is at 143.1 and master/unstable is at 144.3.  If any backports are needed, it would be https://github.com/NixOS/nixpkgs/pull/233553 143.1 -> 144.3 into release-23.05
* 144.3 is currently the latest upstream release.
