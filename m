From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dhall out-of-date 1.39.0 -> 1.40.1
Date: Tue, 24 Aug 2021 20:22:56 +0000
Message-ID: <135519.c904948439@nixpkgs.nixlore.dev>
In-Reply-To: <135519@nixpkgs.nixlore.dev>
References: <135519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135519#issuecomment-904948439
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still new to the Nixpkgs Haskell infrastructure, but I believe this is more of an upstream issue to report against Stackage. The reason why is that I think the Nixpkgs Haskell package set tries to track Stackage nightly as closely as possible and at the time of this writing [Stackage nightly](https://www.stackage.org/nightly-2021-08-24/cabal.config) is still on `dhall ==1.39.0`

This is correct, however we are currently tracking LTS-18 at the moment (since we don't want to upgrade to GHC 9 yet). Thus we'll upgrade dhall when LTS-18 upgrades dhall (with maybe a week or so of delay).
