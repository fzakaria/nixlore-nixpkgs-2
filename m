From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: description may not end in period
Date: Fri, 14 May 2021 21:15:09 +0000
Message-ID: <123015.c841507621@nixpkgs.nixlore.dev>
In-Reply-To: <123015@nixpkgs.nixlore.dev>
References: <123015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123015#issuecomment-841507621
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We certainly can strip dots in cabal2nix. (I mean why wouldn‘t we?) What confuses me is this commit message (that I vaguely remembered) which claims to already have fixed this. But apparently there still are packages with a dot at the end. https://github.com/NixOS/cabal2nix/commit/2a4560c91946870519c28fe23d104c46fe9709c6
