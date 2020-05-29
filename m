From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanopb: init at 0.4.1
Date: Fri, 29 May 2020 06:47:23 +0000
Message-ID: <89070.c635793436@nixpkgs.nixlore.dev>
In-Reply-To: <89070@nixpkgs.nixlore.dev>
References: <89070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89070#issuecomment-635793436
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > interesting way to create tests... not sure if i love or hate it :)
> 
> Would you like to discuss your concerns? It'd be great to get this merged soon.

I would split-off the test part of this PR. Using `passthru.tests` is an interesting idea. However I would like to discuss if we should separate nixosTests from other test derivations. If you break change into two commits, I would cherry-pick one of them two masters.
