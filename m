From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages not deterministic
Date: Sun, 19 Dec 2021 23:24:50 +0000
Message-ID: <151347.c997481525@nixpkgs.nixlore.dev>
In-Reply-To: <151347@nixpkgs.nixlore.dev>
References: <151347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151347#issuecomment-997481525
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are aware of this and it is not possible to fix this (downstream) at the moment, since GHC itself is incapable of producing deterministic compilation results (see e. g. [the wiki page on the problem](https://gitlab.haskell.org/ghc/ghc/-/wikis/deterministic-builds)).

I've seen claims that certain flags can improve the situation, but seemed ~~quite snakeoily~~ impractical to me so far.

Edit: Relevant GHC tickets:

* <https://gitlab.haskell.org/ghc/ghc/-/issues/4012>
* <https://gitlab.haskell.org/ghc/ghc/-/issues/12935>
