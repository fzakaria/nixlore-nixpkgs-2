From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meta: Packaging more agda libraries
Date: Wed, 09 Jun 2021 11:08:30 +0000
Message-ID: <126347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126347
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The agda ecosystem on nixpkgs is currently rather small and only consists of a handful of libraries. This issue is about organising which libraries should be added, and where new libraries can come from. Unfortunately there is no definite package registry for Agda yet.

I would really like if the Agda section in nixpkgs can eventually become a de-facto registry of working agda libraries in the future, so I want to add a lot of libraries that are maintained. Of course not everyone needs to agree with this vision, I'm just laying open my motivation.

The main two places where agda libraries can currently be found (that I know of) are:

* https://wiki.portal.chalmers.se/agda/Main/Libraries: A manually updated list with links to source code and descriptions
* https://github.com/agda/package-index/: A repo with a standardised structure that be read automatically using https://github.com/agda/agda-pkg. (See also https://github.com/NixOS/nixpkgs/pull/87903 for an attempt to use it.)

So to add more agda libraries, we can:

1. Incorporate `agda/package-index` (i.e. revive or rewrite https://github.com/NixOS/nixpkgs/pull/87903) into `nixpkgs`
2. Write more agda library derivations by hand using either of the above links
3. Write agda libraries by hand, but use https://github.com/nmattia/niv or a similar tool to keep sources up to date

The most future-proof approach is certainly a semi-automatic approach like 1. or 3., but I think there is no consensus yet on what the best choice is.

CC @alexarice @neosimsim

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126347
