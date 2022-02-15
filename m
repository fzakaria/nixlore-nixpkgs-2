From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 7.3.3 -> 7.4
Date: Tue, 15 Feb 2022 10:07:30 +0000
Message-ID: <159226.c1040084543@nixpkgs.nixlore.dev>
In-Reply-To: <159226@nixpkgs.nixlore.dev>
References: <159226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159226#issuecomment-1040084543
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR template has this item:
> 
> > Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
> 
> That command should do what you need, I think?

Right. I was fantasizing about a solution that would automatically update the hashes in dependents. I should better take a closer look at `nixpkgs-review`. Sorry.
