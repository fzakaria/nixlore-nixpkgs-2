From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc 9.2
Date: Tue, 17 Aug 2021 11:39:33 +0000
Message-ID: <124999.c900222554@nixpkgs.nixlore.dev>
In-Reply-To: <124999@nixpkgs.nixlore.dev>
References: <124999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124999#issuecomment-900222554
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built GHC 9.2.1 and some very basic packages, seems to work as expected at least on `x86_64-linux`. For next steps, we could try to get all the packages we build on multiple compilers to work: <https://github.com/NixOS/nixpkgs/blob/c523fe857aac0ee374abeb4e0744019ccaa06cee/pkgs/top-level/release-haskell.nix#L295-L315>

However, I think this PR has been open long enough, so I think I'll do another look at the diff later and merge. We can do package fixes in a separate PR as well (also sorry for the lack of activity on this from my side).

Does that sound good? Also cc @maralorn @cdepillabout
