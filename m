From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between pandoc-crossref and haskell-language-server (libHShaddock)
Date: Thu, 27 Oct 2022 20:41:58 +0000
Message-ID: <197389.c1294040567@nixpkgs.nixlore.dev>
In-Reply-To: <197389@nixpkgs.nixlore.dev>
References: <197389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197389#issuecomment-1294040567
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the Cabal version used to build the Setup.hs script does not influence the result hash. ghc-paths does somehow declare a Cabal dependency but only uses Cabal in the Setup.hs script and does not actually link against it.
