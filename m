From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.2.1 -> 1.2.2
Date: Fri, 02 Jul 2021 15:59:48 +0000
Message-ID: <117375.c873100954@nixpkgs.nixlore.dev>
In-Reply-To: <117375@nixpkgs.nixlore.dev>
References: <117375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117375#issuecomment-873100954
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade made `pkgsMusl.haskell.compiler.ghc865Binary` segfault (and thus prevent building of `pkgsMusl.ghc`):

https://github.com/NixOS/nixpkgs/issues/118731#issuecomment-873099795
