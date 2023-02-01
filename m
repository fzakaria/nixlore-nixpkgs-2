From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 02:18:25 +0000
Message-ID: <209870.c1411354580@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1411354580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having said that, I think that a consensus between you and @trofi on what needs to be done should be reached.

Perhaps you should let him do his own reviews.  I don't think you're the right person for me to discuss trofi's opinion with, are you?

> I see no guarantee that GCC 11+ can still be easily patched if it started depending on something else in glibc 2.28+

GCC does not require on *any* glibc-specific features.

Here's the proof: you can build GCC for musl!

What makes you think that GCC will introduce a new requirement like that, and do so in the midst of the 11.x series?
