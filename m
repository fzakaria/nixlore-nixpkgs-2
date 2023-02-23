From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc961: init at 9.6.1
Date: Thu, 23 Feb 2023 19:37:46 +0000
Message-ID: <210973.c1442324958@nixpkgs.nixlore.dev>
In-Reply-To: <210973@nixpkgs.nixlore.dev>
References: <210973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210973#issuecomment-1442324958
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks great! I've tried it out at Mercury and it works well. We can't quite get a full build working because a number of dependencies don't compile, I think mostly due to breaking changes in `mtl` and `transformers`, but the compiler itself seems good.
