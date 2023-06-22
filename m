From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] haskellPackages: update stackage and hackage
Date: Thu, 22 Jun 2023 17:48:35 +0000
Message-ID: <236431.c1603079174@nixpkgs.nixlore.dev>
In-Reply-To: <236431@nixpkgs.nixlore.dev>
References: <236431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236431#issuecomment-1603079174
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quick triage without time to fix:
* We probably need to back pin lsp to 1.6 until the next hls release.
* haskell-gi fixed a pointer issue so we can drop the patch for jsaddle-webkit2gtk
* trie-simple has a probably unnecessary strict upper bound on semialign
* monad-logger-extras has a new instance collision because of an orphan instance they declare. That’s gnarly to resolve.
