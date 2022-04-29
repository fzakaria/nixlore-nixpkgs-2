From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: be less strict about check execution for cross
Date: Fri, 29 Apr 2022 21:55:06 +0000
Message-ID: <140271.c1113784315@nixpkgs.nixlore.dev>
In-Reply-To: <140271@nixpkgs.nixlore.dev>
References: <140271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140271#issuecomment-1113784315
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the manual is failing? Not sure what the issue is there.

Tested out a handful of packages in pkgsCross.gnu32 and they all worked. Will probably need to see what happens on cross-trunk to see if any packages regress, and I imagine it'd be easy to manually disable cross testing for those. So this looks good to me, I say let's give it a shot
