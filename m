From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc 9.2
Date: Wed, 25 Aug 2021 12:09:22 +0000
Message-ID: <124999.c905443309@nixpkgs.nixlore.dev>
In-Reply-To: <124999@nixpkgs.nixlore.dev>
References: <124999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124999#issuecomment-905443309
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failing: <https://hydra.nixos.org/build/150734297/nixlog/2>

Issue seems similar to <https://gitlab.haskell.org/ghc/ghc/-/issues/19950>, but the supposed fix has been backported for 9.2.1 (<https://gitlab.haskell.org/ghc/ghc/-/merge_requests/6323>). Will **need some investigation** (likely the problem is that we are not using the normal XCode toolchain).
