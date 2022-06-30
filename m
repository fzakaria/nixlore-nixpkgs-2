From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] haskell.compiler: ghc922 -> ghc923
Date: Thu, 30 Jun 2022 02:55:15 +0000
Message-ID: <179625.c1170693642@nixpkgs.nixlore.dev>
In-Reply-To: <179625@nixpkgs.nixlore.dev>
References: <179625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179625#issuecomment-1170693642
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar How about just adding ghc923, and keeping ghc922 as well?  That way people who are explicitly using `haskell.compiler.ghc922` won't have any breakage.
