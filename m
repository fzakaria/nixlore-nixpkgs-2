From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Displaylink 55beta evdi v1100
Date: Tue, 08 Feb 2022 14:59:52 +0000
Message-ID: <154647.c1032702823@nixpkgs.nixlore.dev>
In-Reply-To: <154647@nixpkgs.nixlore.dev>
References: <154647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154647#issuecomment-1032702823
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  But don't they have a non-beta option?

Also wondering about this. I'm on unstable, using stable kernel, and the update to evdi & displaylink borked my workstation (autorandr alternatively sees my external screen, then not, then again, etc. trying to setup both screen, failing, and trying again in a loop roughly every second: completely unusable, I had to revert to before the upgrae).

I see that the upper limit on kernel 5.15 was removed now that edvi supports it, so I'll upgrade my kernel to `pkgs.linuxPackages_latest` and see if it fixes it.

EDIT: after upgrading to kernel 5.16.7, it seems to work as expected, at least just a few minutes after boot.
