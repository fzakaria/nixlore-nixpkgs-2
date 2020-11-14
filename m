From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Update Haskell package set to Stackage Nightly (plus other fixes)
Date: Sat, 14 Nov 2020 11:14:29 +0000
Message-ID: <103740.c727190421@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740#issuecomment-727190421
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks for the link to the conversation.

I think I agree with most of the points brought up.  It sounds like Nightly might actually be a better fit for nixpkgs, since we also provide many packages from Hackage that are not in Stackage.  Packages from Hackage are sometimes hard to get working with the slightly older stuff from Stackage.

One concern I have is how often Nightly drops "important" packages.  I remember from about a year or so ago I was quite surprised when Nightly dropped Servant, which has quite a few dependencies in Stackage.  However, I don't actually have any idea how frequent or widespread this kind of breakage is.  Servant is somewhat of a fringe package (even though it has a lot of dependencies), but I wonder what the story is for the more "core" packages, like `lens`, `aeson`, `conduit`, etc.

On Twitch @maralorn suggested that we should do another call for help with making sure our various Haskell packages compile on Nightly / ghc-8.10.2.  I think this sounds like a good idea.
