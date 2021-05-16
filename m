From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] haskell: update package set
Date: Sun, 16 May 2021 11:06:30 +0000
Message-ID: <122719.c841801995@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-841801995
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pacien In commit [0293c96](https://github.com/NixOS/nixpkgs/commit/0293c964de909d7549b2edfe8e0fef1f8411d003) I removed the `ldgallery` top-level job from our `haskell-updates` jobset, and instead made you the maintainer for the `haskellPackages.ldgallery-compiler` package.
> 
> My reasoning for this is that the nodejs portion of `ldgallery` was failing (as you can see in [#122719 (comment)](https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-841765924)), but we don't really care about that for this jobset. We ideally want to only focus on Haskell packages.

Note that they are working on this: #122681.
