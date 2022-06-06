From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Mon, 06 Jun 2022 07:36:11 +0000
Message-ID: <173568.c1147143813@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1147143813
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > like a layering violation to me... but I've learned to accept that some of those just aren't worth fixing.

> Unless you like a challenge!

The costs are often paid in personal friction and generally pissing off of people.  I don't rise to those sorts of challenges.

> but the module system is actually an independent component, independent of NixOS ... where examples of configuration managers are NixOS, nix-darwin, home-manager.

Thanks for pointing out that [home-manager](https://github.com/nix-community/home-manager) can be used standalone, without NixOS.  This gives me a reason to learn about it, and therefore to learn about modules (I don't have any Darwin-capable hardware, so nix-darwin isn't particularly motivating for me).

Somebody should probably update [the wiki](https://nixos.wiki/wiki/Module), which strongly implies that modules are something specific to NixOS:

> Modules are files combined by NixOS to produce the full system configuration. 

Maybe when I understand them better I will make that update.

The fact that `modules` is a subdirectory of `nixos` sends the same message, but it's probably much too late to do anything about that.
