From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] haskellPackages: update stackage and hackage
Date: Tue, 08 Nov 2022 13:31:00 +0000
Message-ID: <199424.c1307227033@nixpkgs.nixlore.dev>
In-Reply-To: <199424@nixpkgs.nixlore.dev>
References: <199424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199424#issuecomment-1307227033
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before merging it seems like we will have to revert our defaults for `ghc94` and `ghc92` to `ghc942` and `ghc924`, respectively, due to [ghc#22425](https://gitlab.haskell.org/ghc/ghc/-/issues/22425) – after giving upstream some time to reproduce and react to this report.
