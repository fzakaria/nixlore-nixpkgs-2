From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sun, 19 Sep 2021 13:20:53 +0000
Message-ID: <130441.c922472905@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922472905
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * When we switch from `ghc8102BinaryMinimal` to `ghc8107BinaryMinimal`, probably the whole situation will change, because the latter will have nothing to do with `gmp`. So that should fix the `pkgsMusl.haskell.compiler.integer-simple` builds, but might break the `pkgsMusl` non-`integer-simple` builds.

I have made PR #138524, which switches `ghc8102Binary` -> `ghc8107Binary` as the bootstrap compiler.

If we're lucky, this will fix the problems.

**I will need others to test if it works** well though, as I don't have much time currently.
