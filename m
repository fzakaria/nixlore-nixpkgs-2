From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] haskellPackages: update stackage and hackage
Date: Sat, 07 Jan 2023 16:47:22 +0000
Message-ID: <209112.c1374537743@nixpkgs.nixlore.dev>
In-Reply-To: <209112@nixpkgs.nixlore.dev>
References: <209112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209112#issuecomment-1374537743
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like the last broken build is [ghcjs on darwin](https://hydra.nixos.org/build/204343438).

That's not ghcjs! Seems like a GHC configure bug on darwin, we'll see. Not a regression, so not a blocker.

Edit: Have a fix for aarch64-linux (likely), darwin remains a mystery…
