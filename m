From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Thu, 20 Oct 2022 12:19:39 +0000
Message-ID: <194749.c1285448834@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#issuecomment-1285448834
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding a new input ... without the still experimental flakes.

I used the word "inputs" but I didn't mean to refer to flakes specifically ...  nix-channel, niv, npins, whatever.

> keeping it updated is a hassle

Keeping it updated like you have to update nixpkgs anyway? How is that a hassle?

> archival of sources in software heritage.

Not sure what this is? If you mean https://github.com/nix-community/nixpkgs-swh it hasn't been working for quite a while.

> What is different about this set from haskell, emacs, vim, node, r... packages?

They are already in nixpkgs, this isn't. Haskell and node are used tree-wide by other packages. The others likely be could be external. This package set seems to be very self-contained, hence much easier to be kept out.

> Trust me, I know how bad modern software can get with a bad internet connection! I had a terrible one

Would have expected a bit more consideration for the people who won't use this and are getting stuck with the bloat anyway.

> until not so long ago.

...

> In nixpkgs there are multiple packages that are individually more than that size.

Again, they already in and this isn't. It doesn't mean we should keep adding more, especially when keeping it out doesn't have much downside.

> There is still something I can do, though I'm not sure if that would be accepted ...

Plenty of packages and sets do this so I don't see why it would be a problem here. 600k is still a lot of bloat so it doesn't change my objection.
