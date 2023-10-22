From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Sun, 22 Oct 2023 22:48:26 +0000
Message-ID: <235230.c1774220741@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#issuecomment-1774220741
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream commit 6c78704d542cebfb56d17474fe9f8395e9defb94 allows us to drop one of the three exceptions, so now only two remain:

- `vc4-elf`
- nixpkgs canonicalizes `""-linux` to `unknown-linux` instead of `pc-linux`
