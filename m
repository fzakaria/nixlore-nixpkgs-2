From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.examples: canonicalize MIPS triples
Date: Sun, 03 Jul 2022 17:20:06 +0000
Message-ID: <180022.c1173139448@nixpkgs.nixlore.dev>
In-Reply-To: <180022@nixpkgs.nixlore.dev>
References: <180022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180022#issuecomment-1173139448
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In Nixpkgs, we assume that the "config" field is a canonicalized GNU
> > triple
> 
> is this documented somewhere ?

No, in fact the documentation [claims otherwise](https://nixos.org/manual/nixpkgs/unstable/#ssec-cross-platform-parameters).  But I don't think we're using LLVM triples in practice.  Perhaps @sternenseemann or @Ericson2314 can weigh in here?
