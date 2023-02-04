From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc944.X11-xft: add missing build-time dependencies
Date: Sat, 04 Feb 2023 00:54:32 +0000
Message-ID: <214129.c1416567812@nixpkgs.nixlore.dev>
In-Reply-To: <214129@nixpkgs.nixlore.dev>
References: <214129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214129#issuecomment-1416567812
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm mostly worried about maintainability here, a better solution is probably doing it like this: https://github.com/NixOS/nixpkgs/pull/214446

I really hope Cabal 3.10 will include a fix for this that we can somehow backport to 3.8 and 3.9…
