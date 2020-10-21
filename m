From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407)
Date: Wed, 21 Oct 2020 00:49:54 +0000
Message-ID: <101214.r513231028@nixpkgs.nixlore.dev>
In-Reply-To: <101214@nixpkgs.nixlore.dev>
References: <101214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101214#pullrequestreview-513231028
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a collection of workarounds for aarch64 to bootstrap ghc8.8.4(default) and ghc8.10.2 using a ghc8.10.2Binary. With these changes these versions of ghc should work as they do on other architectures to the extent that they work on aarch64 (these versions of ghc are considered experimental on Aarch64, and in particular can have race conditions. etc, with parallel builds, discussion of these problems is in issue #97407.)

I didn't read through all of #97407, but could you be more explicit in what the purpose of this PR is?  

For instance, without this PR, is it not possible to build ghc8.8.4 and ghc8.10.2 on aarch64?  (If so, then we should probably prioritize getting this PR in.)

> these versions of ghc are considered experimental on Aarch64, and in particular can have race conditions. etc, with parallel builds

Does "these versions of ghc" refer to ghc-8.8.4 and ghc-8.10.2?  Or are you specifically referring to ghc8_10_2Binary?

If they are experimental (and can have race conditions with parallel builds), then maybe we will have more problems than it is worth having Hydra build and distribute them?
