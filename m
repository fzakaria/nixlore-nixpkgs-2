From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Sat, 18 Sep 2021 14:10:16 +0000
Message-ID: <138418.c922281905@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#issuecomment-922281905
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > OK; I was thinking of PRing definitions of `mainProgram` where useful, but I guess falling back to the eponymous program is a smarter move.
> 
> That's how I'd have preferred it would work, tbh, but that ship seems to have sailed — it wouldn't make sense to have this function work differently from how Nix does it.

Same, I just didn't remember in the moment that `nix run` is a thing.

> > Is there a way to check whether the file exists and is executable, so I can provide a nicer error message in that case?
> 
> Not in lib, because the package hasn't necessarily been build at eval time.

That's what I guessed, but I'm not super-familiar w/ some language details so I figured I'd rather ask.  Thanks for confirming  :purple_heart:
