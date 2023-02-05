From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Sun, 05 Feb 2023 04:57:51 +0000
Message-ID: <205814.c1416923271@nixpkgs.nixlore.dev>
In-Reply-To: <205814@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#issuecomment-1416923271
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking a while to get back to this.  sterni added a workaround for this problem in https://github.com/NixOS/nixpkgs/pull/214446.

Would you be willing to rewrite this PR to use `__CabalEagerPkgConfigWorkaround`?
