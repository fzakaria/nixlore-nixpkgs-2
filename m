From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 22:41:41 +0000
Message-ID: <170550.c1111549451@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1111549451
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DAlperin The version is different, I suppose? 

At flakes.nix, I use:
```
{ inputs.home-manager.inputs.nixpkgs.follows = "nixos-unstable"; };
```
This syncs nixpkgs (`nixos-unstable`) with home-manager. Saves space/resources, builds faster, etc.
Note: `nixos-unstable` is the input name I'm using for `nixos-unstable`.

Does it solve your problem?
