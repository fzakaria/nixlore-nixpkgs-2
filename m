From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Tue, 23 May 2023 02:29:07 +0000
Message-ID: <225191.c1558409585@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1558409585
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like I'm still missing answers to some important questions here.
> 
>     1. Would this be a useful step towards obtaining a binary-free bootstrap of modern GNAT?  If so, how far away are we from such a bootstrap?  That would sidestep my concerns about packaging compilers only used by unmaintained software, because it provides another reason to keep it around.

No, this is still using the same gnat4 binary originally from gentoo. If binary free bootstrapping is wanted I'm happy to look into it for gnat.
