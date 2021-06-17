From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix: wrap with runtime dependencies
Date: Thu, 17 Jun 2021 12:11:02 +0000
Message-ID: <127107.c863185828@nixpkgs.nixlore.dev>
In-Reply-To: <127107@nixpkgs.nixlore.dev>
References: <127107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127107#issuecomment-863185828
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly if you run `${cabal2nix-unstable}/bin/cabal2nix` and don't have `nix-prefetch-scripts` installed globally (or are using a pure shell). So not necessary for our hackage2nix setup, but I thought might as well while I'm at it…
