From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Embedded target triplets (system, config) are used and interpreted incorrectly
Date: Mon, 04 Jul 2022 03:14:24 +0000
Message-ID: <165836.c1173291922@nixpkgs.nixlore.dev>
In-Reply-To: <165836@nixpkgs.nixlore.dev>
References: <165836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165836#issuecomment-1173291922
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah what we do is more like LLVM triples.

Is there a better reference/specification for "LLVM triples" than https://clang.llvm.org/docs/CrossCompilation.html#target-triple ?  Like a complete list of the valid choices for each field?  Or an explanation of how LLVM triples are different from autoconf triples?

It is a little disappointing that they didn't at least cite/acknowledge autoconf's taxonomy, which is very obviously the basis for (and perhaps even a superset of) LLVM's taxonomy and has something like two decades of priority...
