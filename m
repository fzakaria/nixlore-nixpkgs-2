From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.26.4 -> 3.27.7
Date: Tue, 17 Oct 2023 01:25:19 +0000
Message-ID: <260656.c1765508759@nixpkgs.nixlore.dev>
In-Reply-To: <260656@nixpkgs.nixlore.dev>
References: <260656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260656#issuecomment-1765508759
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I admire you by your courage (or should I say reclessness?) in  trying to update cmake - a dependency of a **huge** amount of packages and therefore always shaky to build - as your first contribution.

Visually the code is OK.
However, because CMake is a dependency of many projects **and** causes a massive rebuild  when updated, it should be rebased over the staging branch.

And, guess what, staging is broken right now. https://github.com/NixOS/nixpkgs/pull/261427

My suggestion: 
Spend your energy in something way less bold (like [something not yet in Nixpkgs](https://repology.org/projects/?search=&maintainer=&category=&inrepo=aur&notinrepo=nix_stable_21_11&repos=&families=&repos_newest=&families_newest=)).

Now I will close this. My apologies for this frustrating experience.
