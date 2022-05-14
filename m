From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Sat, 14 May 2022 18:40:11 +0000
Message-ID: <171863.c1126792242@nixpkgs.nixlore.dev>
In-Reply-To: <171863@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#issuecomment-1126792242
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on `master` to address merge conflicts.

I want to make sure this PR gets the appropriate amount of scrutiny given the complexity of the changes, so I definitely don't want it merged prematurely.

However, I'd like to make a bid that, to the extent to which peoples priorities when it comes to reviewing/merging PR in `nixpkgs` are flexible, this PR get a bump in the priority queue, since basically any change to the old `default.nix` file causes merge conflicts which required non-trivial effort to resolve and ensure the changes get properly propagated through the commits in this PR.
