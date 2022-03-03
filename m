From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Thu, 03 Mar 2022 17:25:21 +0000
Message-ID: <160733.c1058296642@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1058296642
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>

> So how do I see which packages still need to be fixed for the merge? I clicked through hydra but I can’t figure out what is relevant or how to get a list of packages.

* Hydra evals will need you to judge what is important and what not (which is challenging for 4k failures, I suppose), there are also the `mergeable` and `maintained` aggregate jobs that bundle some more important packages (mostly by virtue of having a maintainer).
* We have a build report which is updated regularly: <https://github.com/cdepillabout/nix-haskell-updates-status>. It shows packages that have a maintainer and are failing, but also has a list of failing packages sorted by reverse dependencies (you need to expand the relevant `` thingy).
