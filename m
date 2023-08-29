From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Tue, 29 Aug 2023 01:08:32 +0000
Message-ID: <252057.c1696624707@nixpkgs.nixlore.dev>
In-Reply-To: <252057@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#issuecomment-1696624707
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah honestly I'd be okay with using the unstable channel for this too, it shouldn't be a big problem. @amjoseph-nixpkgs originally was worried about this, which prompted me to look into implementing this, and I think it's kind of neat and does have some benefit.

It does go into the direction of a much more beneficial change: Tracking the entire channel history in a git repository, replacing the (now-broken) https://channels.nix.gsc.io/. This would be really neat for pinning in general, you could e.g. say "give me nixos-unstable from 2023-08-23", all in Nix. But probably that should be in a separate repository anyways, not in Nixpkgs itself.
