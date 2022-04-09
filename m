From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8107BinaryMinimal: remove at 8.10.7
Date: Sat, 09 Apr 2022 15:02:15 +0000
Message-ID: <167991.c1094061671@nixpkgs.nixlore.dev>
In-Reply-To: <167991@nixpkgs.nixlore.dev>
References: <167991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167991#issuecomment-1094061671
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, the GHC bindists are somewhere between 2.5GB and 3GB, so we could rely on them now that the output limit got increased to 3GB: https://github.com/NixOS/nixos-org-configurations/pull/206

The question is whether we should, cc @grahamc.
