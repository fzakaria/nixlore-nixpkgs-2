From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] GHC: 8.10.4 -> 8.10.5
Date: Tue, 08 Jun 2021 09:56:13 +0000
Message-ID: <125987.c856633130@nixpkgs.nixlore.dev>
In-Reply-To: <125987@nixpkgs.nixlore.dev>
References: <125987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125987#issuecomment-856633130
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 8.10.5 is affected by [this issue](https://gitlab.haskell.org/ghc/ghc/-/issues/19763) which breaks a lot if not all doctest-based test suites and thus causes serious regressions in `haskellPackages`. Thus I think it we'll need to reevaluate backporting a GHC 8.10.x update for stable when/if 8.10.6 comes out.
