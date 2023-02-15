From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc884.ghc-lib: downgrade to match ghc-lib-parser
Date: Wed, 15 Feb 2023 21:12:14 +0000
Message-ID: <216475.c1432039909@nixpkgs.nixlore.dev>
In-Reply-To: <216475@nixpkgs.nixlore.dev>
References: <216475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216475#issuecomment-1432039909
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `doDistribute` have any effect in the non-default package set?

I didn’t override ghc-lib because everything I built worked without, and I wanted to keep overrides as small as possible. Did that have any negative effect?
