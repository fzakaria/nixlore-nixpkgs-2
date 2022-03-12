From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Sat, 12 Mar 2022 18:52:39 +0000
Message-ID: <160733.c1065941635@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1065941635
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I uploaded `dhall-lsp-server-1.1.0` to Hackage, which replaces the `haskell-lsp` dependency with `lsp`

@Gabriel439 One problem with that is that it still requires `aeson == 1.5.*`, would it be hard to support `aeson >= 2.0`?
