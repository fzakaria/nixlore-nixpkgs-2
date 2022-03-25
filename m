From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools-cross: fix typo which prevents hydra eval
Date: Fri, 25 Mar 2022 03:47:21 +0000
Message-ID: <165733.c1078625187@nixpkgs.nixlore.dev>
In-Reply-To: <165733@nixpkgs.nixlore.dev>
References: <165733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165733#issuecomment-1078625187
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other question: in nixlang, how exactly does one go about figuring out all the places in a codebase that reference a given identifier?

In Haskell, ML, Rust, and even C/C++ I'm accustomed to simply deleting a declaration and then recompiling to figure out "what uses this declaration?"  The compiler will tell me all the places where it is used by producing a compilation error for each of those places.

How do I do this in nixlang?
