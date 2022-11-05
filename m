From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add withSystemd option
Date: Sat, 05 Nov 2022 17:43:13 +0000
Message-ID: <161005.c1304598661@nixpkgs.nixlore.dev>
In-Reply-To: <161005@nixpkgs.nixlore.dev>
References: <161005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161005#issuecomment-1304598661
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs If you can gather a team of people who need/want packages without systemd who would be willing to maintain them

All of them run Guix.

I'm the freak case who can't stand scheme and is thinks nixlang so beautiful that I'm willing to build everything from source and carry (previously) a dozen out-of-tree patches.  This is the *last one* that isn't merged.  I'm sure there are plenty of people interested in using nixpkgs on Linux without systemd but uneasy about having to carry out-of-tree patches.

I understand why NixOS has a hard dependency on systemd and am opposed to changing that.  The Nix community doesn't have the skillset and motivation to do what Guix, Void, Alpine, and Gentoo are doing.  But I also am opposed to nixpkgs depending on systemd.

> I wouldn't mind heavier patches than this either.

~~I would mind that.~~  (Edit: oh, I see, you meant *patches to nixpkgs*, not `.patch` files *in nixpkgs*.  FWIW except for `seatd` all of them were a simple two-liner: add a `systemdSupport` flag and use it to add/remove one or two `configureFlag`s).  None of my `systemdSupport` requires `patch` entries, and I intend to keep it that way.
