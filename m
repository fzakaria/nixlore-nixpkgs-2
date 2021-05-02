From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring the Haskell documentation back into nixpkgs
Date: Sun, 02 May 2021 04:45:33 +0000
Message-ID: <121403.c830739959@nixpkgs.nixlore.dev>
In-Reply-To: <121403@nixpkgs.nixlore.dev>
References: <121403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121403#issuecomment-830739959
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also sounds good to me.  

> I am mentioning this because I‘d like our new workflows and scripts to be documented asap.

Yeah, I think this is important as well.  I'd like to have our new workflows written down somewhere, which was part of the reason I had wanted to write https://github.com/NixOS/nixpkgs/issues/121140#issuecomment-830573332.

Having some workflows we point contributors to would be helpful as well.

One bad thing about the nixpkgs manual is that if we made this switch, it would effectively contain three different kinds of content:

- Tutorials / explanations of how to use the Haskell stuff in Nixpkgs.  This would mainly be for new users, or possibly as a reference for more advanced users.
- An explanation of the workflows for contributing to the Haskell stuff in Nixpkgs.  This would mainly be for people sending PRs to Nixpkgs who aren't the three of us.
- An explanation of the workflows for the `haskell-updates` branch.  This would mainly be for the three of us (or potential future maintainers).

It is somewhat unfortunate having these three mostly(?) non-overlapping things in the same document, but I guess it is all we have for now with the Nixpkgs manual.

(Although I am of the opinion that it is more important that we get these things written down _somewhere_.  I guess I don't really care as much exactly _where_ each of these is written down.)
