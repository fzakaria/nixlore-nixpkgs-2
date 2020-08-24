From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc865.base-noprelude is broken (breaks pandoc on ghc865)
Date: Mon, 24 Aug 2020 01:49:35 +0000
Message-ID: <95970.c678863080@nixpkgs.nixlore.dev>
In-Reply-To: <95970@nixpkgs.nixlore.dev>
References: <95970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95970#issuecomment-678863080
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I'd like to, but there are some dependency issues such that nixpkgs Haskell is overall more broken on ghc 8.8, for my project at least, with more dependency conflicts, mostly relating to base versions. And I want Haskell language server for productivity reasons, which is why I was trying to upgrade nixpkgs.
