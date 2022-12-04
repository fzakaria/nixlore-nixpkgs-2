From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 19 -> 20; GHC 9.0.2 -> 9.2.4
Date: Sun, 04 Dec 2022 09:01:33 +0000
Message-ID: <202022.c1336354029@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022#issuecomment-1336354029
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nek0 We haven't updated to GHC-9.2.5 because of some worrying regressions that affect packages we provide.  For instance: https://gitlab.haskell.org/ghc/ghc/-/issues/22425

We will likely upgrade to GHC-9.2.6 when it is released (assuming it fixes this issue).
