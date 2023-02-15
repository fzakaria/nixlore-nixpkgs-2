From: "dark-ether" <dark-ether@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Wed, 15 Feb 2023 14:06:29 +0000
Message-ID: <205814.c1431424780@nixpkgs.nixlore.dev>
In-Reply-To: <205814@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#issuecomment-1431424780
X-GitHub-Login: dark-ether
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok i took some of my time to work on this and i got almost everything to work, however gi-gdkpixbuf fails due to our version of libdeflate not having a.pc file, there is a [pr](https://github.com/NixOS/nixpkgs/pull/216181) to bump its version so we need to wait that do i just push my version that should work even if it can't be merged or should i wait that pr to merge to push my changes?
