From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 23.03 -> 23.05
Date: Mon, 22 May 2023 06:15:09 +0000
Message-ID: <232621.c1556600254@nixpkgs.nixlore.dev>
In-Reply-To: <232621@nixpkgs.nixlore.dev>
References: <232621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232621#issuecomment-1556600254
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why aren't we using the release tarball?

There are two release tarballs from upstream. We used the `-source`- tarball (which consists of the source files + prebuild grammar files before 23.05). The other release tarball includes already built helix.

It would – of course – be an option to build helix from source and use the mentioned release tarball as a second source and copy the grammar files from it. But at least I like this PR's solution more.
