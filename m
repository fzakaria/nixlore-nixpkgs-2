From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow callCabal2nix callers to tweak its source filtering
Date: Tue, 31 Oct 2023 04:24:42 +0000
Message-ID: <257730.c1786425383@nixpkgs.nixlore.dev>
In-Reply-To: <257730@nixpkgs.nixlore.dev>
References: <257730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257730#issuecomment-1786425383
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ramirez7 Hey, just following up, I think we'd like to merge this, but can you do the following first:

- Rebase on the `haskell-updates` branch.  (We generally ask for all Haskell-related changes to be based on that branch)
- Rewrite commit titles to be in line with https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions (and potentially squash commits if it makes sense)
- Add documentation to the Haskell section of the manual for this change.
