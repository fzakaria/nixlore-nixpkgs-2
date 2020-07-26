From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhdhomerun: git -> 20200521
Date: Sun, 26 Jul 2020 12:12:12 +0000
Message-ID: <93671.c663980315@nixpkgs.nixlore.dev>
In-Reply-To: <93671@nixpkgs.nixlore.dev>
References: <93671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93671#issuecomment-663980315
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running "nix-shell -p nixpkgs-review --show-trace --run "nixpkgs-review pr 93671" works. Installing package locally on my NixOS works.

@titanous Can you check if this package will build on Darwin? It seems like it wants to build with i386 flags which shouldn't be supported on 10.15+.
