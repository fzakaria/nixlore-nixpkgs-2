From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Sun, 10 Apr 2022 15:24:47 +0000
Message-ID: <168113.r937280920@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#pullrequestreview-937280920
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

GHC supports PowerPC in general (see [this wiki page](https://gitlab.haskell.org/ghc/ghc/-/wikis/platforms)), so to match the intention, the predicate should be changed to `isPower` everywhere GHC-related, I believe.

I suspect this is the case in other places as well, as it is indeed confusingly named, good that you caught that!
