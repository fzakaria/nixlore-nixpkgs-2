From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcHEAD: 9.3.20210504 -> 9.3.20210806
Date: Wed, 11 Aug 2021 02:18:17 +0000
Message-ID: <133309.c896447914@nixpkgs.nixlore.dev>
In-Reply-To: <133309@nixpkgs.nixlore.dev>
References: <133309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133309#issuecomment-896447914
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout , well, it did not build on darwin, because a dependency has failed (that does not seem relevant to this PR).

When I look at [the Hydra jobset evaluations](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates#tabs-evaluations), I don't see a large number of changes to the failed jobs, which looks promising; however when I search for `haskell.packages.ghcHEAD` on the `Jobs` tab I don't get any results, I was expecting to get some.

So, in the end I noticed that I don't really know what to look at on Hydra. Sorry to leave this to you, but could you also have a look to see if everything is ok?
