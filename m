From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvm2: fix static compilation; mesa: disable withValgrind if valgrind-light is marked as broken
Date: Sat, 23 Apr 2022 13:32:44 +0000
Message-ID: <169343.c1107472758@nixpkgs.nixlore.dev>
In-Reply-To: <169343@nixpkgs.nixlore.dev>
References: <169343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169343#issuecomment-1107472758
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am mostly trying to fix the infinity recursion issues that I found with this PR, not fixing all compilations issues because I didn't explore them further.
> 
> fair enough, if you prefer that I merge as is, fine by me.

Yeah, I think it is fine. This will at least make it easier to investigate the further issues.

At least for util-linux I think it is just the case of rebasing the `./fix-blkdeactivate.patch` from `lvm2` to version 2.02 (that is used in the musl/static cases). I may even do myself later, but I think it is fine to do this in another PR.
