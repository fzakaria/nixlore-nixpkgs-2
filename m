From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Fri, 11 Mar 2022 11:46:53 +0000
Message-ID: <157056.c1065039776@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1065039776
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I would agree with you if it was named `nixpkgs-lib` or somesuch. The fact that it has such a generic name tells me that it's a generic bag of functions to be extended at will, not something specific to nixpkgs.

I can see the problem with figuring out where things are coming from, but I think this is outweighed by the benefit of having a relatively unified boilerplate for modules, plus the practical uses @roberth and I mentioned.

For a programming language analogy, think of Haskell, where the dependency plumbing happens in the Cabal file (i.e. `flake.nix`) and modules can simply import other modules without worrying about what package they come from (i.e. `{ lib }: lib.my.module.foobar`).
