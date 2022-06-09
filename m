From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 11:08:21 +0000
Message-ID: <176998.c1150986119@nixpkgs.nixlore.dev>
In-Reply-To: <176998@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#issuecomment-1150986119
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m a bit sceptical. haskell.packages.ghc8107.purescript was fixed by me last week and all it took me was about an hour, so I’m not sure all this manually orchestrated stuff is necessary.

Did you jailbreak it?

That's one reason I left the `useJailbreak` option in this PR.  If you flip that on, all the manually orchestrated stuff goes away and it's like a two-line nix expression.  But I'm not sure if ignoring `purescript.cabal`'s version bounds is considered acceptable.  The purescript developers certainly don't like it.
