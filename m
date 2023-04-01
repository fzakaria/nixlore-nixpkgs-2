From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build for `openai-hs`
Date: Sat, 01 Apr 2023 03:32:01 +0000
Message-ID: <223590.c1492815991@nixpkgs.nixlore.dev>
In-Reply-To: <223590@nixpkgs.nixlore.dev>
References: <223590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223590#issuecomment-1492815991
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  i tried that but it fails with:

Ah, sorry about that.  Normally you can use `regenerate-hackage-packages.sh`, but there is a rare case where we've updated the `haskell-updates` branch, and `cabal2nix` itself has broke, so `regenerate-hackage-packages.sh` can't be run!  It is relatively uncommon, but I guess it was just unfortunate timing.

Thanks!
