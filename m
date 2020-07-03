From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcWithPackages: fix for GHC 8.10
Date: Fri, 03 Jul 2020 01:10:36 +0000
Message-ID: <91999.c653279847@nixpkgs.nixlore.dev>
In-Reply-To: <91999@nixpkgs.nixlore.dev>
References: <91999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91999#issuecomment-653279847
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles This is just a backport of https://github.com/NixOS/nixpkgs/commit/abc4f961b4fc36715c73a984b3948657952c16dd to 20.03, right?

1. Could you rebase this on the `release-20.03` branch instead of `nixos-20.03`.  I know the names sound like they should be opposite, but `release-20.03` is the actual branch that things should be backported to.  The `nixos-20.03` branch just directly tracks the 20.03 channel.  It is not possible to merge PRs into it.

1. When backporting changes, can you make sure to use `git cherry-pick -x`?  This makes it easier to track where cherry-picks came from for anyone looking through the history.
