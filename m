From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc962: init at 9.6.2
Date: Fri, 26 May 2023 12:57:22 +0000
Message-ID: <234165.c1564355218@nixpkgs.nixlore.dev>
In-Reply-To: <234165@nixpkgs.nixlore.dev>
References: <234165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234165#issuecomment-1564355218
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've added the 9.6.2 package set and reverted the update of the default GHC 9.6 version. I'll do some more testing and merge this. The update of the default 9.6 version will be handled separately on `haskell-updates`. If that looks we can backport that change as well.
