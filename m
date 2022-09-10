From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Tree-sitter: rewrite update script partially in python
Date: Sat, 10 Sep 2022 16:20:33 +0000
Message-ID: <190083.c1242762229@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083#issuecomment-1242762229
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (eg, one python script without spawning)
> 
> That’s a hefty assumption though. How would you replace shelling `nix-prefetch-git` in the python script?

Oh, that's valid. The main issue of current impl is about mixing logic and data in bash/nix/python parts and cross-calling around. `curl` and `nix-prefetch-*` invocations are acceptable though.

> yes of course, that’s the whole idea behind incremental refactoring. First the complexity increases, then it shrinks.

You can mark this PR as draft if it is not complete.
