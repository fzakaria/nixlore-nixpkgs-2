From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 21.08.5.1 -> 21.08.8.2
Date: Mon, 09 May 2022 08:40:57 +0000
Message-ID: <172106.c1120814477@nixpkgs.nixlore.dev>
In-Reply-To: <172106@nixpkgs.nixlore.dev>
References: <172106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172106#issuecomment-1120814477
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the taking care of this package and the backport, but please try to do them [as described in CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#backporting-changes). If the commits are `cherry-pick -x`d, that makes it much easier to cross-reference between branches. For this, it probably would have been enough to cherry-pick 5294f556395b9d0552f60322a19c1efb41d3b687, a394a39401236f06e7469323c5ef8a63dcedaa39 and 5c52081c13eed291246b12c6ea5660296a7d4193 instead of coming up with a whole new commit.
