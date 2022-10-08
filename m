From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Sat, 08 Oct 2022 08:34:08 +0000
Message-ID: <194749.c1272266538@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#issuecomment-1272266538
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't change that it's still 1MB extra bloat in shallow checkouts.

That's less than 0.5% of nixpkgs, for more than a thousand of FOSS games and game mods. That seems like a good tradeoff to me

> Why can't it live in an external repo?

That question applies to every single package or package set though, doesn't it?

And it has been discussed to death:

* #15480
* https://github.com/NixOS/rfcs/pull/109
* #14897
* https://discourse.nixos.org/t/wild-idea-how-about-splitting-nixpkgs-and-nixos/11487?u=fgaz
* https://discourse.nixos.org/t/nixpkgss-current-development-workflow-is-not-sustainable/18741?u=fgaz
* https://discourse.nixos.org/t/we-need-more-defined-guidelines-for-package-inclusion/3592?u=fgaz
  * Answers to the three questions there are yes, yes, and yes
* Off topic in #107539 starting from https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-778886930
* Probably more

Regarding generated sets, the closest to a conclusion that I got from all those discussions is: Let's wait until flakes are stable to discuss this again, meanwhile generated sets are fine.

Regarding general package inclusion, this package set is updated upstream, will be updated here because it's automated, and [is used by many](https://monitor.rubenwardy.com/d/3ELzFy3Wz/contentdb?orgId=1&viewPanel=2)
