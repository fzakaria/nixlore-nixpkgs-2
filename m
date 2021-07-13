From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update ap-normalize version 0.1.0.1
Date: Tue, 13 Jul 2021 22:36:22 +0000
Message-ID: <130138.c879450879@nixpkgs.nixlore.dev>
In-Reply-To: <130138@nixpkgs.nixlore.dev>
References: <130138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130138#issuecomment-879450879
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are using LTS-18 at the moment, as nightly has upgraded to GHC 9.0.1. The next stackage update will have ap-normalize it seems, as LTS 18.2 has ap-normalize 0.1.0.1 already. Consequently there is nothing to be done at this time for the *unstable* channel,  but waiting.

Automatically generated config files are checked in to ease reproducing the package set.

Note that updating packages in stable (in the limited fashion the backport policy allows) works [like this](https://github.com/NixOS/nixpkgs/blob/2a96414d7e350160a33ed0978449c9ff5b5a6eb3/pkgs/development/haskell-modules/non-hackage-packages.nix#L40). You'll also have to target the `release-21.05` branch instead of the channel branch which is managed automatically. We'd accept a PR updating `ap-normalize` to 0.1.0.1 for 21.05 in this way.
