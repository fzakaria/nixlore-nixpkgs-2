From: "makoConstruct" <makoConstruct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation clarification request: Explain why we need both self and super
Date: Wed, 24 May 2023 03:13:59 +0000
Message-ID: <233712.c1560401106@nixpkgs.nixlore.dev>
In-Reply-To: <233712@nixpkgs.nixlore.dev>
References: <233712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233712#issuecomment-1560401106
X-GitHub-Login: makoConstruct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think this page https://nixos.wiki/wiki/Overlays addresses what's missing from the description pretty directly! Should the description link to this specific page instead of just gesturing towards the entire nixpkgs documentation?

I'd be inclined to rename `self` and `super` to `originalpkgs` and `overlayedpkgs` but I'll report back after I've thought more about the functional inheritance analogy (Edit: and after I've thought more about the... fact that self wraps back around from the output (before I can understand naming conventions in functional inheritance I must first unerstand naming conventions in functional inheritance)), methods are packages, packages are called with nixpkgs so I concede it might really make sense to call the input pkgs "self" (everywhere). It's still confusing to call first class functions methods, but maybe this is always what methods are in the functional world.
