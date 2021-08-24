From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't recompile xmonad.
Date: Tue, 24 Aug 2021 20:49:51 +0000
Message-ID: <133455.c904964371@nixpkgs.nixlore.dev>
In-Reply-To: <133455@nixpkgs.nixlore.dev>
References: <133455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133455#issuecomment-904964371
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding ghc and haskellPackages.xmonad to environment.systemPackages seems to have no effect on this.

The error message seems to indicate that the dependency package is available, but GHC is not told (via the `-package` flag) to use it. I'm have no clue about xmonad and especially xmonad recompilation (does this even work on NixOS?), but hopefuly this helps you in debugging?
