From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Tue, 04 Jul 2023 23:11:33 +0000
Message-ID: <235230.c1620819459@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#issuecomment-1620819459
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.gnu.org/archive/html/config-patches/2023-07/msg00002.html This will make it accept `riscv64-unknown-none-elf`. The trick is `none` can still be parsed as a vendor by default (for backwards compat), but we can *also* accept `none` as a kernel with `elf` as an "OS".
