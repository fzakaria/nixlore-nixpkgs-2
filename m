From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Backport_=E2=80=98Add_=E2=80=9Cplace-cursor-at?= =?utf-8?q?=E2=80=9D_to_top-level_packages=E2=80=99_to_=E2=80=98release-20?= =?utf-8?q?.09=E2=80=99_branch?=
Date: Tue, 06 Apr 2021 08:02:35 +0000
Message-ID: <118626.c813916877@nixpkgs.nixlore.dev>
In-Reply-To: <118626@nixpkgs.nixlore.dev>
References: <118626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118626#issuecomment-813916877
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> at the time the haskellPackages set was generated on 20.09, place-cursor-at wasn't available in hackage yet. This is not something easily fixable without introducing a lot of updates in haskellUpdates which are breaking ones

You could still package it with `cabal2nix` and add it to `non-hackage-packages.nix` for example. That's not too hard, unless the package requires very recent dependencies; usually not the case.

Don't feel obliged though.
