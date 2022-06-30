From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add option for explicitly named network interfaces
Date: Thu, 30 Jun 2022 12:08:05 +0000
Message-ID: <178290.c1171138957@nixpkgs.nixlore.dev>
In-Reply-To: <178290@nixpkgs.nixlore.dev>
References: <178290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178290#issuecomment-1171138957
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


tl;dr: This PR is **not blocked** and can be reviewed by any maintainer who is familiar with NixOS networking.

> > Oh, I'm actually replacing `build-vms.nix` by modules in
> > ```
> > * [nixosTest: modularity and matrix #176557](https://github.com/NixOS/nixpkgs/pull/176557)
> > ```
> >   
> > The changes in `build-vms.nix` can be applied to the `testing/network.nix` file instead.
> > I'm arranging to run aforementioned PR on Hydra. I think this PR can be the next one to run there.
> 
> Got it. Should I wait until that gets merged and rebase? Or should I just cut a branch off of yours?

Ok, while the big refactor is in a good shape, we won't be able to get it properly reviewed and merged in the coming 3 weeks.
The listed maintainer is occupied during this time, and as for myself, I already went far over my time budget with my own contributions as well, so this PR isn't going to receive a review from the two of us until around that time at least.

That all said, this PR isn't anything that can't be ported to my branch, and if another maintainer can review and merge this in the meanwhile, that is fine by me. I don't see any issues with how the code is structured.
