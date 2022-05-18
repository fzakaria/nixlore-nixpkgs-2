From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules/packages: Improve `checkFlags` handling
Date: Wed, 18 May 2022 22:23:47 +0000
Message-ID: <171177.c1130627038@nixpkgs.nixlore.dev>
In-Reply-To: <171177@nixpkgs.nixlore.dev>
References: <171177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171177#issuecomment-1130627038
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So how should I proceed?
Maybe it's fair to say "we're in ZHF. it's not time to fix this" and move on.
Will that mean this will get merged after 22.05 is cut?

Surely we have a bunch of Go based packages that simply cannot pass unit tests. So another thing I can do is to go over the failing packages and disable their tests with a TODO for me and their maintainers.

I believe it'd be good to ship a correct `goBuildModule`  and `goBuildPackage` with 22.05.

I'm relatively new to NixOS, and have little-to-no understanding of its release engineering practices. I'd love to hear your thoughts.
