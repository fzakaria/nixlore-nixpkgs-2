From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Expand list of supported platforms
Date: Mon, 24 Jul 2023 22:29:16 +0000
Message-ID: <143732.c1648711213@nixpkgs.nixlore.dev>
In-Reply-To: <143732@nixpkgs.nixlore.dev>
References: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732#issuecomment-1648711213
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We _at least_ need a way to organize the blessed platform list that is supported by the official nixpkgs CI that outputs signed NARs for cache.nixos.org.

This is already in the hydra jobset configuration.  How else do you think Hydra knows what outputs to build and sign?

> Then what's the way forward here? Just have the tiers listed in the manual?

Sure.  The RFC is about *documentation*.  Indeed, its one-sentence description of itself is "Document the way to describe the level of support a platform can expect in Nixpkgs."

The only place those lists need to appear *as code* is in Hydra's job lists (where they already do) and OfBorg's configuration files (where they already do).

Putting it elsewhere is just gratuitous imposition of policy, not mechanism.
