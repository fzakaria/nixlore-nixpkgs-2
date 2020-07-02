From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: Fix haskell version 2.6.1
Date: Thu, 02 Jul 2020 01:28:16 +0000
Message-ID: <90143.c652726479@nixpkgs.nixlore.dev>
In-Reply-To: <90143@nixpkgs.nixlore.dev>
References: <90143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90143#issuecomment-652726479
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this because the current version is 2.6.1 so it doesn't make a duplicate?

I think this is what is happening.  If you don't think this should be the case, then you can open an issue on the `cabal2nix` repo, which contains the program `hackage2nix`, which is responsible for this.

> In any case, is there any way to get an alias for 2.6.1 which won't break when 2.6.2 comes out?

I'm not sure there is a good way to do this.

I guess you could always do something like `haskellPackages.Agda_2_6_1 or haskellPackages.Agda`.
