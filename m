From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-cohttp: `ocaml-crunch` -> `crunch`
Date: Thu, 02 Feb 2023 01:46:19 +0000
Message-ID: <170664.c1413032719@nixpkgs.nixlore.dev>
In-Reply-To: <170664@nixpkgs.nixlore.dev>
References: <170664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170664#issuecomment-1413032719
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we don't have binary cache
> 
> Why not? The `ocaml-crunch` package is about 2Mio.

Ah my bad It is accessible from top level so it get a binary cache entry and packages in ocamlPackages sub level doesn't get cached. Ok updated my argument.

I still think this change is a good thing but I think the correct patch is to find why it keep reference on ocaml used to build it.
