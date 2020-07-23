From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] ghc: do not use ld.gold with musl libc
Date: Thu, 23 Jul 2020 03:03:01 +0000
Message-ID: <93687.c662796529@nixpkgs.nixlore.dev>
In-Reply-To: <93687@nixpkgs.nixlore.dev>
References: <93687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93687#issuecomment-662796529
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Is building something like this sufficient to test that this is working (well, at least for ghc865)?  Although I imagine this might timeout on ofborg:

@GrahamcOfBorg build pkgsStatic.haskellPackages.lens
