From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generated haskell packages include incorrect dependencies
Date: Sat, 20 Aug 2022 18:31:41 +0000
Message-ID: <187430.c1221382434@nixpkgs.nixlore.dev>
In-Reply-To: <187430@nixpkgs.nixlore.dev>
References: <187430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187430#issuecomment-1221382434
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MangoIV Having more tooling to automatically generate different constraint-solving-solutions for the haskell package set in nixpkgs is a frequently desired feature. (At least frequently desired by me.) It would cover quite a few of the use cases, which currently can only be covered by haskell.nix without manual intervention.
I mean something like `haskell.ghc922.packageSetFor "singletons" "3.1"`. This is not impossible to pull off, but there is no one working on this.
