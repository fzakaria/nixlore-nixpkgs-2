From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: 0.1.2.0 -> 0.1.3.0
Date: Fri, 04 Jun 2021 00:34:48 +0000
Message-ID: <125563.c854272194@nixpkgs.nixlore.dev>
In-Reply-To: <125563@nixpkgs.nixlore.dev>
References: <125563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125563#issuecomment-854272194
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any issues with this approach?

Huh, I'm surprised this works.  I didn't realize you could just completely override existing packages in `pkgs/development/haskell-modules/non-hackage-packages.nix`.

I'm also not too worried about technical debt on the release branches, but @roberth could you add a comment to `pkgs/development/haskell-modules/non-hackage-packages.nix` explaining what is going on with this override?  I imagine it would be confusing if someone stumbled over this.
