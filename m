From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: xdg-desktop-portal-gtk variant that doesn't pull in GSD/networkmanager/etc
Date: Thu, 12 Oct 2023 14:33:41 +0000
Message-ID: <229702.c1759735066@nixpkgs.nixlore.dev>
In-Reply-To: <229702@nixpkgs.nixlore.dev>
References: <229702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229702#issuecomment-1759735066
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Would it be feasible to extract just the settings schemas from g-s-d, and then use those for `xdg-desktop-portal-gtk` to avoid pulling in all of the other `g-s-d` dependencies?

I keep carrying a hack and I'm trying to get my nixpkgs fork under control ... but I can't bare to see NM and WebkitGTK being unnecessarily built for my systems.

I'm asking in the GTK matrix room too, for some advice.

Given that there's an xdg-desktop-portal-gnome, I don't see why the gtk one should pull in so much of gnome stuff.
