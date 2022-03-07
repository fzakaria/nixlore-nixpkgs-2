From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Mon, 07 Mar 2022 14:27:26 +0000
Message-ID: <160733.c1060745754@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1060745754
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The amazonka build errors should be fixed once https://github.com/brendanhay/amazonka/releases/tag/2.0.0-rc1 lands. But I think until that is available as a proper hackage release amazonka should be dropped from the package set (Stackage nightly did the same)
