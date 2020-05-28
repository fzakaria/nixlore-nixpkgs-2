From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.shh: Disable tests
Date: Thu, 28 May 2020 09:32:18 +0000
Message-ID: <89092.c635230577@nixpkgs.nixlore.dev>
In-Reply-To: <89092@nixpkgs.nixlore.dev>
References: <89092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89092#issuecomment-635230577
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Thanks for sending this PR.

Two things:

- The correct branch is actually `release-20.03` (not `nixos-20.03`).  I realize this is confusing, and it seems like everyone is making this mistake recently.
- You'll have to directly edit the `pkgs/development/haskell-modules/hackage-packages.nix` file and remove the `broken = true;` and `hydraPlatforms = [];` lines for `shh`.  The process for doing this is different from the `haskell-updates` branch.  It is not automated on the release branches.
