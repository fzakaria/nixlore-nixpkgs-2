From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reanimate-svg: disable tests & unmark broken
Date: Wed, 22 Jun 2022 11:43:46 +0000
Message-ID: <178511.c1162994971@nixpkgs.nixlore.dev>
In-Reply-To: <178511@nixpkgs.nixlore.dev>
References: <178511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178511#issuecomment-1162994971
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regenerate it from what?

The current hackage state, as well as a bunch of files in `pkgs/development/haskell-modules` that are used as inputs.  Although that shouldn't matter for this PR.  But definitely feel free to read through that script to see exactly what is going on.

> How do you do that? It seems like these packages only define Haskell dependencies

Here's the first example I found:

https://github.com/NixOS/nixpkgs/blob/e1e08fe28bf0588a41cd556eac40b98d2793da99/pkgs/development/haskell-modules/configuration-nix.nix#L121-L124

You could add a similar override to `configuration-nix.nix`.

This kind of thing can sometimes be a little tricky to get right, so feel free to ask questions if you get stuck or have problems.
