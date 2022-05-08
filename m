From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monkeys-audio: Fix compilation using an older version of gcc
Date: Sun, 08 May 2022 19:40:29 +0000
Message-ID: <171682.c1120475861@nixpkgs.nixlore.dev>
In-Reply-To: <171682@nixpkgs.nixlore.dev>
References: <171682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171682#issuecomment-1120475861
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not a lawyer or a reviewer, but, the limit on "playback, encoding, or tagging support" doesn't cover redistribution

Quoting from the 2nd item in the license:

> Monkey's Audio source can be included in GPL and open-source software

And that's exactly what we are doing here in Nixpkgs, so it seems to me.

I think I'll merge it as is. If anyone else feels in the future thinks my decision is incorrect feel free to change the Nix expression, while asking me for a review. Thanks @RamKromberg for voicing your opinion, and most importantly finding the links and suggesting that the license of this software is not trivial.
