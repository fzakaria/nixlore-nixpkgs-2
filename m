From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc942: make it work
Date: Sat, 01 Oct 2022 22:07:17 +0000
Message-ID: <191618.c1264492398@nixpkgs.nixlore.dev>
In-Reply-To: <191618@nixpkgs.nixlore.dev>
References: <191618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191618#issuecomment-1264492398
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hspec-core` is overridden globally (and nowhere else it seems) and the alleged `hspec-core-2.10.6-1YaOpTrOnZw95xaaCyezQr` doesn't show up in the dependency graph printed by Cabal itself which makes this extremely strange. No clue where it could be passed in…

~~I guess worth looking into the tasty overrides for the normal package set, but seems unlikely.~~

~~Nvm, seems like we have two hspec-core derivations somehow.~~

Edit: fixed
