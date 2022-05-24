From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twisted: remove dropin.cache files
Date: Tue, 24 May 2022 18:04:20 +0000
Message-ID: <174239.c1136273343@nixpkgs.nixlore.dev>
In-Reply-To: <174239@nixpkgs.nixlore.dev>
References: <174239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174239#issuecomment-1136273343
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if nixpkgs wants Twisted's plugin cache to work differently so it works better in nixpkgs, feel free to talk to me about it

One idea that immediately comes to mind is having a cache file per package, e.g. `dropin.cache.d/twisted` and `dropin.cache.d/magic-wormhole-transit-relay`. Each package would put its plugins in some kind of "namespace" that should usually match the package name.

I'm also interested in knowing how much of a slowdown not having the cache files actually is.
