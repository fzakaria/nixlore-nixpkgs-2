From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 19 -> 20; GHC 9.0.2 -> 9.2.4
Date: Sat, 03 Dec 2022 22:50:50 +0000
Message-ID: <202022.c1336273000@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022#issuecomment-1336273000
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `nix-diff` is failing to build because of a too-strict version bound.  I sent a PR loosening it here: https://github.com/Gabriella439/nix-diff/pull/64.  If this gets merged in and released (or even if a hackage revision is made), then `nix-diff` should start building again.

cc @Gabriella439
