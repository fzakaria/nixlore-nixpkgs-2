From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cryptohash-sha512: fix by jailbreaking
Date: Wed, 09 Dec 2020 00:08:54 +0000
Message-ID: <106333.r547736976@nixpkgs.nixlore.dev>
In-Reply-To: <106333@nixpkgs.nixlore.dev>
References: <106333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106333#pullrequestreview-547736976
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for fixing this up, this LGTM!  `haskell-packages.nix` should be updated in about 24 hours, and this package will be unmarked broken.  The `haskell-packages` branch should get merged into `master` in a week or so.

> We could add a version check because the jailbreak can be removed when the package gets updated. If this one gets a new version it will certainly include the fix. Not sure how to make that in a maintainable way.

We've tried to do this in the past, but it ended up being more trouble than it is worth :-\

We are always looking for suggestions of how we can improve here, or even just more people to help review nixpkgs issue with the [haskell](https://github.com/NixOS/nixpkgs/labels/6.topic%3A%20haskell) label.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
