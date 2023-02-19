From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] haskellPackages: update stackage and hackage
Date: Sun, 19 Feb 2023 09:30:16 +0000
Message-ID: <215925.c1435937000@nixpkgs.nixlore.dev>
In-Reply-To: <215925@nixpkgs.nixlore.dev>
References: <215925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215925#issuecomment-1435937000
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Known issue: GHC 9.2.6 panics when compiling some profiling objects: https://gitlab.haskell.org/ghc/ghc/-/issues/23000

Workaround is disabling profiling for affected packages (which we should do for type-naturals probably in the next PR).
