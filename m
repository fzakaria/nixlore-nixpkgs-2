From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: 2.5.1 -> 2.6.0
Date: Wed, 26 Jan 2022 21:08:42 +0000
Message-ID: <156648.c1022604120@nixpkgs.nixlore.dev>
In-Reply-To: <156648@nixpkgs.nixlore.dev>
References: <156648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156648#issuecomment-1022604120
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that build fails on aarch64-darwin is known before the merge:

The ofborg checks for `*-darwin` commonly take a lifetime due to the length of the queue caused by our small fleet for those systems. This has essentially caused me to not wait for those evals before merging since they can take days to run.

I can't recall now whether more machines have been added at this point, but it seems as if now they are just slower than `*-linux` evals, but not taking days, so I have to re-learn to wait for them.
