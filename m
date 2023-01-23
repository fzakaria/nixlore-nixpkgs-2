From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc94: package builds fail if Requires.private in required pc file are not available in the build environment
Date: Mon, 23 Jan 2023 23:42:12 +0000
Message-ID: <212192.c1401157174@nixpkgs.nixlore.dev>
In-Reply-To: <212192@nixpkgs.nixlore.dev>
References: <212192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212192#issuecomment-1401157174
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point, someone had posted about having to add a bunch of `addPkgconfigDepend` when building the `haskell-gi` family of libraries with ghc-9.4.  As far as I know, no one ever figured out what was wrong, or why it is required on ghc-9.4, and not ghc-9.2.

(_edit_: after a little searching, I think I was thinking of https://github.com/NixOS/nixpkgs/pull/205814)

I just took a look, and it appears that `zeromq4-haskell` builds fine with ghc-9.2.

If you're able to look into this, and figure out why `zeromq4-haskell` builds fine on ghc-9.2 and not ghc-9.4, it would be very helpful.
