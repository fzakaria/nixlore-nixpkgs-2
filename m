From: "jbuchermn" <jbuchermn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript marked as unsupported on aarch64-darwin
Date: Fri, 29 Jul 2022 12:29:29 +0000
Message-ID: <183481.c1199220726@nixpkgs.nixlore.dev>
In-Reply-To: <183481@nixpkgs.nixlore.dev>
References: <183481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183481#issuecomment-1199220726
X-GitHub-Login: jbuchermn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for this detailed information! I did not know this has been tried and discussed before the agreed-upon and working solution is to use the binary packages.

I tried using `haskell.packages.ghc923.purescript` but at least on the first try it didn't work. I'll keep on trying and use my working derivation meanwhile. At least it's clear, there's no need for an additional source-built purescript derivation in nixpkgs.

So I'm closing this issue, thanks to all.

> Edit: First concrete step forward would be to check if upstream has aarch64-darwin binaries / to request them.

Hopefully this will happen in the future.
