From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptools: stable file ordering for sdist
Date: Wed, 02 Dec 2020 11:56:10 +0000
Message-ID: <105680.c737184275@nixpkgs.nixlore.dev>
In-Reply-To: <105680@nixpkgs.nixlore.dev>
References: <105680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105680#issuecomment-737184275
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that might be a good idea if we encounter this a few more times on the r13y journey. Right now it is the only place we've seen that being required?

Using grep shows we use it for
- NixOS system tarball
- bazel packages
- docker tools
- kernel headers
- bootstrap tools

We don't tar so often, however, if I would use tar in a `nix-build`, I would want it to be reproducible.
