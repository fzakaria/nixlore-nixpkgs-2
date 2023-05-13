From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: futhark
Date: Sat, 13 May 2023 23:47:24 +0000
Message-ID: <230127.c1546770072@nixpkgs.nixlore.dev>
In-Reply-To: <230127@nixpkgs.nixlore.dev>
References: <230127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230127#issuecomment-1546770072
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a very mysterious error.  `/nix/store/js0wf10x2hadd3fnd9i6j8l56wdn634v-language-c-quote-0.13.0.1/lib/ghc-9.2.7/x86_64-linux-ghc-9.2.7/libHSlanguage-c-quote-0.13.0.1-KfWcD4Bd2sC5r3CSAb4Aab-ghc9.2.7.so` looks like a corrupted file - it starts with 640KiB of zeroes.  Could be a GHC bug.
