From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Wed, 23 Feb 2022 16:10:54 +0000
Message-ID: <160733.c1048948095@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1048948095
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the nix-diff upper bound for `attoparsec`

I'm working on switching the `dhall-lsp-server` dependency on the deprecated `haskell-lsp` to the newer `lsp` package

However, I have no idea how to fix the `pipes-extras` failure.  That looks like an unrelated issue with the `reflection` package
