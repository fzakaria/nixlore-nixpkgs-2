From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.examples: canonicalize MIPS triples
Date: Sun, 03 Jul 2022 18:11:28 +0000
Message-ID: <180022.c1173146884@nixpkgs.nixlore.dev>
In-Reply-To: <180022@nixpkgs.nixlore.dev>
References: <180022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180022#issuecomment-1173146884
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I don't think we're using LLVM triples in practice.

I don't think so either.  What we're using are either autoconf tuples or multiarch tuples.  They are exactly the same thing except in [two cases involving older 32-bit architectures](https://wiki.debian.org/Multiarch/Tuples#Why_not_use_GNU_triplets.3F).

> > In Nixpkgs, we assume that the "config" field is a canonicalized GNU triple

> is this documented somewhere ?

Suggested documentation: #180030
