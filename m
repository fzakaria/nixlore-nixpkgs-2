From: "TheDukeofErl" <TheDukeofErl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: 0.12.0 -> 0.12.2
Date: Sat, 13 Aug 2022 02:35:45 +0000
Message-ID: <179088.c1213636496@nixpkgs.nixlore.dev>
In-Reply-To: <179088@nixpkgs.nixlore.dev>
References: <179088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179088#issuecomment-1213636496
X-GitHub-Login: TheDukeofErl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or build 0.12.2 and patch my commit on top

I'd probably recommend against that for the time being... to keep it brief, 0.12.2 and releases prior to it have license issues with doing that :/

Going forward, applying patches shouldn't be an issue, but for the time being, I'd be very cautious and definitely advise against it. It's probably best to either go off of git, apply all the changes available in a patch (every commit from 0.12.2 to now), or just wait until it's sorted out (next release).

Sorry for any confusion on this front, I just really don't want to see Nix end up in a position like the AUR once was in. I can go into greater detail but I don't want to clog up the Nix repos with silly issues from upstream.
