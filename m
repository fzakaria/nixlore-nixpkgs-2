From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix ghcjs 8.6 [haskell-updates]
Date: Mon, 24 Aug 2020 20:37:24 +0000
Message-ID: <96193.c679352893@nixpkgs.nixlore.dev>
In-Reply-To: <96193@nixpkgs.nixlore.dev>
References: <96193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96193#issuecomment-679352893
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhruvio If you wanna try to test that changes to the yaml file do the following:

1. Clone nixos/cabal2nix
2. Symlink your nixpkgs into cabal2nix/nixpkgs
3. Run caba2nix/regenerate-nixpkgs.sh

See that script for more explanations in the comments.

EDIT: We should _really_ make a written how-to guide about this …
