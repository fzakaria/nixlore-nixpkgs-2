From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sun, 19 Sep 2021 12:27:13 +0000
Message-ID: <130441.c922465935@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922465935
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [According to Gitlab](https://gitlab.haskell.org/ghc/ghc/-/commit/8306501020cd66f683ad9c215fa8e16c2d62357d) (and [PR](https://gitlab.haskell.org/ghc/ghc/-/merge_requests/5925)), that change is in `ghc-8.10.6-release` and onwards, but nixpkgs uses the older version `ghc8102BinaryMinimal`.

I have now reflected that in PR #138523 in our packaging of `ghc8107BinaryMinimal`, which still had the `gmp` dependency copy-pasted in `propagatedBuildInputs`.
