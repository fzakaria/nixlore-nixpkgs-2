From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Switch GHC 9.0.2 and GHC 9.2.1 to bignum-native
Date: Mon, 31 Jan 2022 17:58:26 +0000
Message-ID: <156835.c1026052677@nixpkgs.nixlore.dev>
In-Reply-To: <156835@nixpkgs.nixlore.dev>
References: <156835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156835#issuecomment-1026052677
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, can you adjust the commit message according to CONTRIBUTING.md? So prefixed with `haskell.compiler.ghc{902,921}: ` or similar. Tested build and compiling test executables, no references to gmp encountered.
