From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc94: package builds fail if Requires.private in required pc file are not available in the build environment
Date: Sun, 05 Feb 2023 05:41:40 +0000
Message-ID: <212192.c1416928366@nixpkgs.nixlore.dev>
In-Reply-To: <212192@nixpkgs.nixlore.dev>
References: <212192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212192#issuecomment-1416928366
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto sterni created a workaround for this issue in https://github.com/NixOS/nixpkgs/pull/214446.  Do you want to send a PR for these packages using this new `__CabalEagerPkgConfigWorkaround` function?
