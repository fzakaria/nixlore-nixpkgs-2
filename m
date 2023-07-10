From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-plan-bounds: Unbreak, add myself as maintainer
Date: Mon, 10 Jul 2023 11:39:16 +0000
Message-ID: <242609.c1628792185@nixpkgs.nixlore.dev>
In-Reply-To: <242609@nixpkgs.nixlore.dev>
References: <242609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242609#issuecomment-1628792185
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jailbreak-cabal intentionally leaves bounds inside conditionals alone in order not to mess with Cabal's flag solver. I guess base-compat is in a conditonal? In that case you need to patch the cabal file (for now at least, until https://github.com/haskell/cabal/pull/9016 is done).
