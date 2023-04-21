From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc94: 9.4.4 -> 9.4.5
Date: Fri, 21 Apr 2023 08:02:32 +0000
Message-ID: <227293.c1517435899@nixpkgs.nixlore.dev>
In-Reply-To: <227293@nixpkgs.nixlore.dev>
References: <227293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227293#issuecomment-1517435899
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn we only build the compilers for the 9.4 series. Doing a round of GHC removals is probably prudent (maybe after branch-off), but I want to do it independently of updating the GHCs. The 9.2 series has kind of confirmed this approach for me — we had a lot of bad bugs forcing us to roll back, still having the old versions is very useful then while the brave can use the most recent one anyways.

Built `haskell.packages.ghc945.haskell-language-server`, seems to work.
