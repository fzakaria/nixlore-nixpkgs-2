From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Frames-streamly: fix build
Date: Sat, 08 May 2021 20:25:39 +0000
Message-ID: <122227.c835499425@nixpkgs.nixlore.dev>
In-Reply-To: <122227@nixpkgs.nixlore.dev>
References: <122227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122227#issuecomment-835499425
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing these haskell fixups! We generally try to stabilize the set on a separate branch (`haskell-updates`) and merge it into `master` regularly. Therefore when looking for build failures the [haskell-updates jobset](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates) is a good point of reference. If you could target `haskell-updates` as well that'd be nice, since editing the `configuration-*.nix` files on two branches simutaneously just causes merge conflicts.
