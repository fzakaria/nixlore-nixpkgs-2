From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.7 -> 1.1.9
Date: Fri, 05 Nov 2021 19:54:05 +0000
Message-ID: <138180.c962177045@nixpkgs.nixlore.dev>
In-Reply-To: <138180@nixpkgs.nixlore.dev>
References: <138180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138180#issuecomment-962177045
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is on my radar, but what of the regressions that @vcunat pointed out? Are we sure they're resolved and that there aren't further regressions?

As part of the work I'm doing on this nvidia stuff, I'm considering adding a level somewhere to make the egl-wayland configuration flexible so the user could override nvidia with a different version of upstream egl-wayland. That might upgrades easier, we could keep a few versions side-by-side even and pick a default, let users opt-in, etc.
