From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] haskellPackages: update stackage and hackage
Date: Sun, 27 Jun 2021 09:57:03 +0000
Message-ID: <127833.c869135325@nixpkgs.nixlore.dev>
In-Reply-To: <127833@nixpkgs.nixlore.dev>
References: <127833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127833#issuecomment-869135325
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cabal2nix failure on darwin is due to <https://github.com/NixOS/nixpkgs/issues/128266>. Note that this is happening on `master` too, so we don't need to block on it getting fixed.
