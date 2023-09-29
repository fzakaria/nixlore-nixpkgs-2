From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jax requires jaxlib at runtime
Date: Fri, 29 Sep 2023 23:47:14 +0000
Message-ID: <258089.c1741587229@nixpkgs.nixlore.dev>
In-Reply-To: <258089@nixpkgs.nixlore.dev>
References: <258089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258089#issuecomment-1741587229
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, peak memory usage during tests with -j3 was ~15 GB for me, so I suggest we give pytest-xdist another chance, because that reduced test time down to 17 minutes.
