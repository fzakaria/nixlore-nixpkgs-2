From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Sun, 11 Aug 2024 11:37:36 +0000
Message-ID: <163583.c2282728663@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#issuecomment-2282728663
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would a flake be useful for getting it reliably running on my own machine + others without going through the nixpkgs? And this PR is about getting it all cooked up into nixpkgs? I can definitely do some R&D into either and try to get it all fixed up. A series of commits to haxe + our dependencies allowed us to get native apple silicon working, and it gave me the thirst for more... Hopefully should make the games stability a bit more well rounded :)

I think I already have a flake for it, with some mod. Now I haven’t looked at what that new update is thought. (and I’ll probably update this PR one day. But I get sidetracked easily). You can take a look at that. https://github.com/marius851000/funkinnur It’s an opiniated experiment with using JSON to define input, then processing them via Nix, while the definition stay (mostly) Nix-agnostic.
