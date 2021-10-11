From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: cran and bioc package bump
Date: Mon, 11 Oct 2021 04:12:28 +0000
Message-ID: <137751.c939664562@nixpkgs.nixlore.dev>
In-Reply-To: <137751@nixpkgs.nixlore.dev>
References: <137751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137751#issuecomment-939664562
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I've been out of internet range for a little while.

No problem about dropping this PR in favour of a newer package set. 

Regarding package bump frequency, monthly is fine for my purposes. I use Nix to pin the package set for projects, rather than get bleeding edge CRAN packages. When the package set was getting to around 3 months old, I was starting to notice new features in packages that I couldn't get in Nix yet, so I made overlays. The overlays were useful for Github packages too, but that's another PR : )  

Updates that are more frequent than monthly won't hurt if they are automated, but I wouldn't want to spend human time fetching them or fixing broken packages. I also don't know how Nixpkgs handles automatic PRs to bump package sets, I get the impression it would be discouraged.
