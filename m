From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] haskellPackages: update stackage and hackage
Date: Thu, 22 Jul 2021 04:01:57 +0000
Message-ID: <130424.c884641800@nixpkgs.nixlore.dev>
In-Reply-To: <130424@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424#issuecomment-884641800
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything is looking pretty good.

The problems with `pkgsMusl.haskell.compiler.integer-simple` should stop showing up with https://github.com/NixOS/nixpkgs/pull/130441.

However, it looks like the problems with `pkgsMusl.haskell.compiler` are being caused because of a problem compiling Python3 with musl. @nh2
