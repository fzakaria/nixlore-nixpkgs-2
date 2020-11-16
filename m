From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Update Haskell package set to Stackage Nightly (plus other fixes)
Date: Mon, 16 Nov 2020 10:01:09 +0000
Message-ID: <103740.c727872894@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740#issuecomment-727872894
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I got this down to zero eval errors.

We are now at 5933 building packages, down from 6044 before the switch to stackage nightly. This is not so bad.

Sadly right now some of the most important packages are still broken. e.g. cabal-install, stack, hls, git-annex, neuron …

So, still a lot to do.
