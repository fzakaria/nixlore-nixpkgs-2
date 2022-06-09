From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pypy3Packages.bootstrapped-pip: fix build
Date: Thu, 09 Jun 2022 08:42:50 +0000
Message-ID: <176963.c1150842326@nixpkgs.nixlore.dev>
In-Reply-To: <176963@nixpkgs.nixlore.dev>
References: <176963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176963#issuecomment-1150842326
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There should be no reason this is different between pypy and cpython. Has this issue been investigated further and reported on the pip tracker?
> 
> Not yet. What was the reason for `rm pyproject.toml` in [252ae44](https://github.com/NixOS/nixpkgs/commit/252ae444165fe4be8c8b3e3fc42a1c4eb857d609) ?

We could not do a PEP517/518/pyproject/toml installation at least not during bootstrapping. This is going to be the new default.
