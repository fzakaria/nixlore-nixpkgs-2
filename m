From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.7 -> 1.1.9
Date: Sat, 20 Nov 2021 02:24:17 +0000
Message-ID: <138180.c974577717@nixpkgs.nixlore.dev>
In-Reply-To: <138180@nixpkgs.nixlore.dev>
References: <138180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138180#issuecomment-974577717
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually using a commit or two beyond 1.1.9 just for fun (it's a minor change), and as far as I can tell, Plasma and Gnome are working (and seemingly well after bumping up my refresh rates in their respective settings), but this is just further confirmation of what @fabianhjr has reported. That and we have a test report with the 470 series driver, so I also agree that blockers are resolved.

If there's no objections, I'll merge this in the next day or two, I'd love to have this and #145319 be in `nixos-unstable` soon to test all end-to-end.
