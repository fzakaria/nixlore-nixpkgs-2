From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.riscv*.buildPackages.clang_10+ will fail to build due to passing a Clang-specific option to gcc
Date: Wed, 25 Aug 2021 20:36:41 +0000
Message-ID: <135628.c905855848@nixpkgs.nixlore.dev>
In-Reply-To: <135628@nixpkgs.nixlore.dev>
References: <135628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135628#issuecomment-905855848
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. Yes that fixes it. Would you like me to make a PR? Also out of curiosity, are there any wrapped-clang's available for cross compile? It is possible to pull down the default headers manually using a source package within a shell (default headers are all you need really in a nostd environment), but if there is a build package that already does this that I am missing, it would simplify things.
