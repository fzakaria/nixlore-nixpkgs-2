From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_CXXSTDLIB_COMPILE missing in stdenv
Date: Sun, 24 Sep 2023 09:25:22 +0000
Message-ID: <257051.c1732529557@nixpkgs.nixlore.dev>
In-Reply-To: <257051@nixpkgs.nixlore.dev>
References: <257051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257051#issuecomment-1732529557
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OH, I completely overlooked where you add flags from `libcxx-cxxflags`. So, yes, the issue I originally addressed is resolved. But the problems remains with `clangd` since we use `llvmPackages.clang` and not `llvmPackages.libcxxClang`. Using the latter solves the issue. At least the problem is now much more simpler. Will create a separate issue for this, apologies to everyone.
