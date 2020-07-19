From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hcoord: fix build
Date: Sun, 19 Jul 2020 13:26:12 +0000
Message-ID: <93469.c660643498@nixpkgs.nixlore.dev>
In-Reply-To: <93469@nixpkgs.nixlore.dev>
References: <93469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93469#issuecomment-660643498
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen Thanks for trying to get this fixed.

Two things:

1. Can you send these Haskell-related updates to the `haskell-updates` branch, instead of `master`?
2. Normally we prefer to wait for upstream to just make a new release fixing these types of problems, since it is less work for us.  Can you wait a week, and if upstream doesn't respond or create a new release, then we can come back to this PR.  Also, in the future, we prefer to call `fetchpatch` on the commit or PR responsible, rather than just updating the underlying source.  There should some examples of using `fetchpatch` for this in the configuration.nix file you can copy.
