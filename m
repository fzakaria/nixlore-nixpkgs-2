From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.shh: Disable tests
Date: Thu, 28 May 2020 09:37:48 +0000
Message-ID: <89092.c635233326@nixpkgs.nixlore.dev>
In-Reply-To: <89092@nixpkgs.nixlore.dev>
References: <89092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89092#issuecomment-635233326
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * The correct branch is actually `release-20.03` (not `nixos-20.03`).  I realize this is confusing, and it seems like everyone is making this mistake recently.

I know that.^^ I just forgot.

>     * You'll have to directly edit the `pkgs/development/haskell-modules/hackage-packages.nix` file and remove the `broken = true;` and `hydraPlatforms = [];` lines for `shh`.  The process for doing this is different from the `haskell-updates` branch.  It is not automated on the release branches.

Well I already did that in #88719 . But I didn‘t realize at that time, that the tests are broken on hydra, that‘s why I unbroke a broken package.
