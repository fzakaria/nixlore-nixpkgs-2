From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-23.05] ghc: 9.2.7 -> 9.2.8
Date: Tue, 30 May 2023 14:12:27 +0000
Message-ID: <235009.c1568509950@nixpkgs.nixlore.dev>
In-Reply-To: <235009@nixpkgs.nixlore.dev>
References: <235009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235009#issuecomment-1568509950
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius @mweinelt This is a full rebuild of the haskell package set, but contains the fix for a [nasty GHC runtime problem when using certain kernel versions](https://discourse.haskell.org/t/facing-mmap-4096-bytes-at-nil-cannot-allocate-memory-youre-not-alone/6259). The change is already merged into `master`, feel free to merge this backport at any point that suits the 23.05 staging cycle, I'm not really in the loop there.
