From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages: allow hnix-store-{core,remote} 0.5
Date: Thu, 08 Jul 2021 15:23:31 +0000
Message-ID: <129634.c876530916@nixpkgs.nixlore.dev>
In-Reply-To: <129634@nixpkgs.nixlore.dev>
References: <129634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129634#issuecomment-876530916
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just an idea: if to produce a lot of files (maybe a file per project/package) - there probably would be drastically fewer regeneration diff conflicts (I think).

I don‘t think this is necessary. Merge conflicts in the hackage-packages.nix are not that common in the first place.
I have never noticed a merge conflict caused by two unrelated packages. I assume the 99% of all our merge conflicts come from changes to the same package. And those are honest, real merge conflicts.
