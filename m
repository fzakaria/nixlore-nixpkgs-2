From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.gcadapter-oc-kmod: 1.4 -> unstable-2021-12-11
Date: Mon, 23 May 2022 19:49:47 +0000
Message-ID: <174121.c1135076300@nixpkgs.nixlore.dev>
In-Reply-To: <174121@nixpkgs.nixlore.dev>
References: <174121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174121#issuecomment-1135076300
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the only necessary change is the -Wno-declaration-after-statement added to the makefile, so it should also be possible to add that to cflags and remain on a tagged release.

Yeah, I chose this way because IME cflags never get cleaned up when they're no longer required, but patches / updates do.  So this way we should end up with a cleaner package in the long run.
