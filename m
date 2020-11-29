From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC fixing build-mix
Date: Sun, 29 Nov 2020 04:06:23 +0000
Message-ID: <105002.c735339978@nixpkgs.nixlore.dev>
In-Reply-To: <105002@nixpkgs.nixlore.dev>
References: <105002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105002#issuecomment-735339978
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I don't really have a horse in this race, but I personally like the approach of having a tool that reads a lock file and output your nix dependencies from that ([`cabal2nix`](https://github.com/NixOS/cabal2nix), [`node2nix`](https://github.com/svanderburg/node2nix), [`pypi2nix`](https://github.com/nix-community/pypi2nix), etc). I started writing [`rebar32nix`](https://github.com/ankhers/rebar32nix) but never got around to finishing it. Maybe I should just to get the ball rolling on one approach.

Either way, I am more than happy to help out in whichever direction is deemed the most appropriate.

As for the big ball of mud that is the current beampackages, I have been wanting to tear that out for a while and start anew.
