From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcHEAD: 9.3.20210504 -> 9.3.20210806
Date: Wed, 11 Aug 2021 04:31:34 +0000
Message-ID: <133309.c896492472@nixpkgs.nixlore.dev>
In-Reply-To: <133309@nixpkgs.nixlore.dev>
References: <133309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133309#issuecomment-896492472
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when I search for haskell.packages.ghcHEAD on the Jobs tab I don't get any results, I was expecting to get some

Ah, so we don't actually build any packages from `haskell.packages.ghcHEAD` on Hydra.  We don't really expect that any packages will be able to be built.  But we still provide `haskell.compiler.ghcHEAD` for users that want to use it, and build it on Hydra.

So the only thing you should be able to find a job for is `haskell.compiler.ghcHEAD`.
