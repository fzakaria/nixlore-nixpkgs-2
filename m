From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixpkgs manual in CommonMark using sphinx+myst and jupyter-book
Date: Sat, 28 Nov 2020 09:16:31 +0000
Message-ID: <105036.c735175650@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036#issuecomment-735175650
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know much about the various options available, but I have a preference for matching whatever Nix is already doing if it is acceptable https://github.com/NixOS/nix/tree/master/doc/manual

I don't see how `mdBook` will handle the large amount of nesting we have. The Nixpkgs manual is significantly bigger, and currently we have it already divided into parts, which both DocBook and `jupyter-book` support. Maybe `mdBook` does as well, I could only find `heading-split-level`.

The reason I went for Sphinx is how customizable it is and the already existing mature ecosystem it has. I also would like to have runnable code-cells like I have [here](https://github.com/FRidh/nix-tutorials) (currently broken).

> One disadvantage of MyST is that the syntax is even more convoluted than XML – we would replace English-like tags with weird and unmemorable combinations of symbols. Using CommonMark with MDX has much more uniform syntax.

I find MDX also appealing. Would you suggest any implementation? Not having looked much further, Gatsby seems to better support more nested contents like ours.
