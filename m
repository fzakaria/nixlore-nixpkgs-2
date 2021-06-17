From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix: wrap with runtime dependencies
Date: Thu, 17 Jun 2021 07:54:32 +0000
Message-ID: <127107.c863017412@nixpkgs.nixlore.dev>
In-Reply-To: <127107@nixpkgs.nixlore.dev>
References: <127107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127107#issuecomment-863017412
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm convinced now that the cabal2nix - cabal2nix-unwrapped distinction is good, so I've cut down this PR to only wrap `cabal2nix-unstable` which we don't use in a way yet where an unwrapped version would make sense.
