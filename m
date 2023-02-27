From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc: 9.2.4 -> 9.2.6
Date: Mon, 27 Feb 2023 22:53:54 +0000
Message-ID: <215852.c1447236226@nixpkgs.nixlore.dev>
In-Reply-To: <215852@nixpkgs.nixlore.dev>
References: <215852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215852#issuecomment-1447236226
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hellwolf We do often backport the latest compilers to 22.11 if there is someone who will do the work.  Would you be willing to open a PR for this?

Note that you shouldn't change the default Haskell compiler in 22.11, just add 9.2.6 as an additional compiler.
