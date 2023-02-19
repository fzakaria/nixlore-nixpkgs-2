From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.ormolu: fix eval by bumping version
Date: Sun, 19 Feb 2023 23:47:40 +0000
Message-ID: <217238.c1436134626@nixpkgs.nixlore.dev>
In-Reply-To: <217238@nixpkgs.nixlore.dev>
References: <217238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217238#issuecomment-1436134626
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this PR! Content looks fine.

Can you please reword the commit to something like `haskell.packages.ghc94.ormolu: Fix eval by bumping version`. (The part in front of the colon is the important one to fit our contributing guidelines.)

The PR framing might be a bit misleading. ormolu is not a dependency of ghc, so it does not break its build.
Most likely you are using a dev-environment which depends on ormolu.
