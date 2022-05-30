From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: rename examples.nix to all.nix, include alias
Date: Mon, 30 May 2022 15:39:06 +0000
Message-ID: <175341.r989510391@nixpkgs.nixlore.dev>
In-Reply-To: <175341@nixpkgs.nixlore.dev>
References: <175341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175341#pullrequestreview-989510391
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Yes please! This was pretty annoying the first time I saw it

> ###### Future Changes
> 
> If this commit is merged I will submit separate PRs to update all the references to `lib.systems.examples` in nixpkgs so they point to `lib.systems.all` instead.
> 

Why plural *"PRs"*? Better to do it in one swoop to avoid more new references being added. 

> At some point in the future I would like to gradually migrate towards removing the alias, in steps: merge this commit, then replace the `examples.nix` alias with a `throw`, then drop `examples.nix` entirely -- with no more than one step taken in each twice-per-year release.

Did you mean `trace` instead of `throw`? That'd seem more reasonable and would also let us know if there's anything blocking removal. (think Nix uses this somewhere)
