From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM output reorganization makes bfd unable to find LLVMGold.so
Date: Mon, 17 May 2021 14:27:48 +0000
Message-ID: <123361.c842371329@nixpkgs.nixlore.dev>
In-Reply-To: <123361@nixpkgs.nixlore.dev>
References: <123361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123361#issuecomment-842371329
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just remember that most llvm changes will be a stdenv-rebuild for darwin.

Indeed, what would you prefer: Fixing this in this staging-next cycle (early, as in merge a PR today), or after branch-off at some point via staging-21.05?

LTO-support in clang doesn't seem too important for nixpkgs itself, but it degrades the quality of `clangStdenv` of course.
