From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Tue, 08 Aug 2023 23:10:39 +0000
Message-ID: <247490.c1670431590@nixpkgs.nixlore.dev>
In-Reply-To: <247490@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#issuecomment-1670431590
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to clear the air a bit here.

I poured an insane amount of hours into #235230, which (a) fixes our triple-parser and (b) establishes a test suite so it stays fixed.  This was @sternenseemann's idea (although he originally suggested doing it by writing a *bash interpreter* in Nix, which I elected not to do).  I picked up that idea and ran with it, all the way to the finish line, at considerable personal cost.

@sternenseemann  and @Ericson2314, both of you seem to have activately ignored that PR.  That's not such a big deal.  However with this PR #247490 (and #247922 and #247923) you both seem to be going to incredible lengths to Frantically Cobble weird whack-a-mole workarounds for all the bugs that *are already fixed cleanly* by #235230.  That really, really bothers me.  I can handle being ignored, and I take pride in being able to stand down when somebody proposes a better solution than mine.  But that's not what's happened here.  You two are going out of your way to piece together ugly kludges in order to avoid having to merge *or even review* #235230.

I have no idea why you are going to such great lengths to do this.  It is weird. But I'll certainly keep that in mind the next time I'm tempted to work on one of sterni's ideas.  I feel like I got bamboozled pretty badly there.
