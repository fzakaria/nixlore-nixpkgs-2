From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc944.X11-xft: add missing build-time dependencies
Date: Thu, 02 Feb 2023 12:00:41 +0000
Message-ID: <214129.c1413625696@nixpkgs.nixlore.dev>
In-Reply-To: <214129@nixpkgs.nixlore.dev>
References: <214129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214129#issuecomment-1413625696
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out in https://github.com/NixOS/nixpkgs/pull/214145#discussion_r1094381316, this packages does not genuinely have more dependencies, but Cabal is overeager in checking `PKG_CONFIG_PATH`. I would prefer a different way of fixing this, sadly upstream Cabal hasn't come up with a solution yet.
