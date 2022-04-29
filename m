From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hare programming language: init
Date: Fri, 29 Apr 2022 01:08:06 +0000
Message-ID: <170359.c1112792714@nixpkgs.nixlore.dev>
In-Reply-To: <170359@nixpkgs.nixlore.dev>
References: <170359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170359#issuecomment-1112792714
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this not be marked as broken on darwin? 

It can, but it will be useless...

> I understand upstream's sentiment but it _is_ free software and we have the right to package it for as many operating systems as we want.

Okay, go for it.

- [ ] Port QBE to Darwin
- [ ] Port hare to Darvin
  - [ ] Port the compiler to Darwin
  - [ ] Port the runtime to Darwin
- [ ] Maintain that port (or the patchset) in a separate tree because the upstream will refuse to provide support for a proprietary platform (well, Darwin kernel is open source but the only "distro" really running it is the Cupertinian one :) )
- [ ] Provide the patches to this Nix expression

Follow the model:

https://briancallahan.net/blog/20220427.html

P.S.: Sorry being a bit harsh here, but (disclaimer) I don't have a Mac machine to hack.
So I can't really test anything Mac-related, and I can happily delegate this to the Mac users. Anyone is free to try, after all.
