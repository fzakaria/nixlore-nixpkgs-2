From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: ghc921 -> ghc922
Date: Wed, 09 Mar 2022 16:06:24 +0000
Message-ID: <163426.c1063089251@nixpkgs.nixlore.dev>
In-Reply-To: <163426@nixpkgs.nixlore.dev>
References: <163426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163426#issuecomment-1063089251
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We won't be able to merge this into `master` sadly, as the `ghc-lib-{,parsers,parsers-ex}` for 9.2.1 stop building with 9.2.2. Updating the packages in question on master is probably more trouble than it's worth.
