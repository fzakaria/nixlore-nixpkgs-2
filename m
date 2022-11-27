From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak selected packages
Date: Sun, 27 Nov 2022 23:23:05 +0000
Message-ID: <203327.c1328367137@nixpkgs.nixlore.dev>
In-Reply-To: <203327@nixpkgs.nixlore.dev>
References: <203327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203327#issuecomment-1328367137
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I think traditionally our bar for jailbreaks in configuration-common is a link to an upstream issue or PR regarding those wrong bounds.

I agree with this in general, but right now we have so many things that are broken.  I'd be worried how long it would end up taking to get `haskell-updates` merged in if we had to upstream all of our `dontCheck` and `doJailbreak` changes.  (Although once we get `haskell-updates` basically in a working state this round, I think we should go back to trying to at least report things upstream.)
