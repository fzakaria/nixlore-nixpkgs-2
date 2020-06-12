From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: Fix haskell version 2.6.1
Date: Fri, 12 Jun 2020 08:39:48 +0000
Message-ID: <90143.c643150990@nixpkgs.nixlore.dev>
In-Reply-To: <90143@nixpkgs.nixlore.dev>
References: <90143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90143#issuecomment-643150990
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect this is set somewhere in nixpkgs. I'll have a look

It is set in nixpkgs, because `hackage2nix` is used to generate the `hackage-packages.nix` (or whatever the name is) file, which internally uses `cabal2nix`.

I imagine you'll have to send a PR to `cabal2nix` to fix this.  (Or maybe make sure a known license is used in the upstream Agda.cabal file?)
