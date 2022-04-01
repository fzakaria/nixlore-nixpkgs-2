From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] haskellPackages: update stackage and hackage
Date: Fri, 01 Apr 2022 15:22:59 +0000
Message-ID: <166460.c1086033647@nixpkgs.nixlore.dev>
In-Reply-To: <166460@nixpkgs.nixlore.dev>
References: <166460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166460#issuecomment-1086033647
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well eventually the `zlib` change is going to land in master which is when we'll have to do a set rebuild in `haskell-updates` (unless we want to cause the rebuild on `master`), so we could do it a that point. Another option could of course be merging `staging-next` into `haskell-updates` and then waiting for that to be merged — never tried that before and not sure if it's wise.
