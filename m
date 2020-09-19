From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: gnome3: Update all gnome3. packages
Date: Sat, 19 Sep 2020 16:54:04 +0000
Message-ID: <98216.c695331440@nixpkgs.nixlore.dev>
In-Reply-To: <98216@nixpkgs.nixlore.dev>
References: <98216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98216#issuecomment-695331440
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @doronbehar I'm inclined to close this PR as we usually prefer to have an update commit for each package etc. (which #59372 actually allows to be done automatic), and we'd have to move it to a branch into nixpkgs anyways so the hydra jobset can run.
> 
> History can be rewritten but certainly having a `gnome-3.38` branch in `NixOS/nixpkgs` would be better. I propose this scheme:
> 
>     1. Open a PR for merging a new branch `NixOS/gnome-3.38` into staging.
> 
>     2. Tell contributors to target their PRs to the branch `gnome-3.38`, or push directly to it, if permitted.
> 
>     3. Declare a hydra jobset for this `gnome-3.38` branch, while it's PR is open.

... we already do this
