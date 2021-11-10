From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-direnv: use nix (2.4) and remove enableFlakes
Date: Wed, 10 Nov 2021 05:24:31 +0000
Message-ID: <145236.c964799354@nixpkgs.nixlore.dev>
In-Reply-To: <145236@nixpkgs.nixlore.dev>
References: <145236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145236#issuecomment-964799354
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Maybe nix shouldn't be baked into this package at all; couldn't it just use the environment's Nix? That would make it easier for users to upgrade their nix to whichever version works best for them, considering that flakes are still in development.
> > 
> > 
> > If someone does not want to use flakes, they don't have to. `use flake` is independent from `use nix`.
> 
> True, but not what I was trying to say. I think some people will want to upgrade from stable nix (which also supports flakes) to nixUnstable which will contain more fixes. With the current setup, this requires users to set `nix` in an overlay, which seems unnecessary. Most tools don't pin Nix, so I wonder if this one needs to.

I personally don't care if it is pinned or not. I introduced this hard-coding based on feedback with other people: https://github.com/nix-community/nix-direnv/issues/52 cc @anka-213 @hmenke
