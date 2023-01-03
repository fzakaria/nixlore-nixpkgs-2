From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcHEAD: get JS backend to work
Date: Tue, 03 Jan 2023 16:11:57 +0000
Message-ID: <208879.c1369952806@nixpkgs.nixlore.dev>
In-Reply-To: <208879@nixpkgs.nixlore.dev>
References: <208879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208879#issuecomment-1369952806
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably blocked on #194634, as the JS backend [requires](https://gitlab.haskell.org/ghc/ghc/-/wikis/javascript-backend#js-backend-fails-during-stage1-with-error-symbol-memset-missing-functype) https://github.com/llvm/llvm-project/commit/2368f18eb305ae9d5a4f2110c048e5daf5007992.
