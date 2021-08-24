From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dhall out-of-date 1.39.0 -> 1.40.1
Date: Tue, 24 Aug 2021 15:26:03 +0000
Message-ID: <135519.c904742078@nixpkgs.nixlore.dev>
In-Reply-To: <135519@nixpkgs.nixlore.dev>
References: <135519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135519#issuecomment-904742078
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still new to the Nixpkgs Haskell infrastructure, but I believe this is more of an upstream issue to report against Stackage.  The reason why is that I think the Nixpkgs Haskell package set tries to track Stackage nightly as closely as possible and at the time of this writing [Stackage nightly](https://www.stackage.org/nightly-2021-08-24/cabal.config) is still on `dhall ==1.39.0`

I also haven't been pinged by Stackage to fix any `dhall`-related build failures or bounds failures, so I think the only thing to do here is to just wait until they bump the Dhall version.
