From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] haskellPackages: update stackage and hackage
Date: Wed, 03 Nov 2021 01:41:35 +0000
Message-ID: <142641.c958590788@nixpkgs.nixlore.dev>
In-Reply-To: <142641@nixpkgs.nixlore.dev>
References: <142641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142641#issuecomment-958590788
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there are some `ghc921` problems on aarch64, as well as various problems on Darwin.

In talking to @sternenseemann, we decided it might be alright to ignore the ghc921 problems on aarch64 for now (since there isn't a fix upstream yet??), but if anyone wants to look into it, it would of course be appreciated.
