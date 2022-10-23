From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perf: Remove the quadratic behavior in haskellPackages.ghcWithPackages
Date: Sun, 23 Oct 2022 22:00:52 +0000
Message-ID: <194391.c1288210413@nixpkgs.nixlore.dev>
In-Reply-To: <194391@nixpkgs.nixlore.dev>
References: <194391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194391#issuecomment-1288210413
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskell.packages.ghc94` is a package set of derivations, not a single derivation. `ps.ghc` *is* a derivation, but shadowed due to Nix's scoping rules.
