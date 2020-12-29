From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: Unable to compile VirtualBox kernel modules with kernel 5.10
Date: Tue, 29 Dec 2020 19:32:07 +0000
Message-ID: <107648.c752215621@nixpkgs.nixlore.dev>
In-Reply-To: <107648@nixpkgs.nixlore.dev>
References: <107648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107648#issuecomment-752215621
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In the meantime I will look for the possibility of using an IF for kernel versions >= 5.10 and applying the patch only to them.
> 
> Patches should be applied unconditionally (so they fail loudly when they don't apply), not only in corner cases. They of course then needs to be written to work with both kernels (but that should be the case here)

Okay, I got lost here, in theory this patch is only necessary from 5.10 onwards, so should we test it on a lower one and if everything works add it?

It can also have some other side effect, for now I'm just using via vagrant (as I usually do) and I would like someone else to test it too.
