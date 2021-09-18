From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] palemoon: 29.4.0.2 -> 29.4.1
Date: Sat, 18 Sep 2021 17:23:53 +0000
Message-ID: <138356.c922342995@nixpkgs.nixlore.dev>
In-Reply-To: <138356@nixpkgs.nixlore.dev>
References: <138356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138356#issuecomment-922342995
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138356` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- palemoon

This was run with 6 build threads. Hydra currently only builds PM with 2 threads and 29.4.0.2 builds fine on there too.

Should we try limiting the max amount of `NIX_BUILD_CORES` and see if that fixes ofborg over the next few bumps?
