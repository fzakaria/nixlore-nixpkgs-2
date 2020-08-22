From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Sat, 22 Aug 2020 23:34:30 +0000
Message-ID: <95369.c678708979@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-678708979
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ingenieroariel Those questions are not dumb.

I do the following to regenerate the file:
1) git clone git@github.com:nixos/cabal2nix
2) symlink your nixpkgs to cabal2nix/nixpkgs
3) run cabal2nix/regenerate-nixpkgs.sh

Then I actually commit the changes, so that the PR can be tested more easily.

Regarding the broken list: Yeah, I just use the search in the text editor. I don‘t use any other tooling to edit it.
