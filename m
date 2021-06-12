From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typed-ast: 1.4.1 -> 1.4.3
Date: Sat, 12 Jun 2021 16:50:55 +0000
Message-ID: <126636.c860079111@nixpkgs.nixlore.dev>
In-Reply-To: <126636@nixpkgs.nixlore.dev>
References: <126636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126636#issuecomment-860079111
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but pytestCheckHook doesn't work for this for
> 
> Doing `rm -r typed_ast` in `preCheck` should do the trick.

I considered that too -- the other thing I considered was changing directory up one level in preCheck, but... in terms of fragility I prefer this approach, I think?
