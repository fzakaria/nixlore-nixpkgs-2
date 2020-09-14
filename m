From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheesecutter: unstable-2019-12-06 -> unstable-2020-04-03
Date: Mon, 14 Sep 2020 19:58:10 +0000
Message-ID: <97939.c692280085@nixpkgs.nixlore.dev>
In-Reply-To: <97939@nixpkgs.nixlore.dev>
References: <97939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97939#issuecomment-692280085
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing. I don't believe we have a `-framework SDL` in Nixpkgs, just the bare SDL `.dylib`s? In any case, it seems `Makefile.mac` mostly just adds wrapping to build an `CheeseCutter.app` and put it into a `.dmg` image for convenience.

I've switched back to the regular `Makefile.ldc` for all platforms. Does this approach compile and work better?
