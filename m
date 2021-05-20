From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: fetchpatch to fix execution on wayland; some cleanup
Date: Thu, 20 May 2021 21:14:40 +0000
Message-ID: <121493.c845481782@nixpkgs.nixlore.dev>
In-Reply-To: <121493@nixpkgs.nixlore.dev>
References: <121493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121493#issuecomment-845481782
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I understand that it can be frustrating if a drive-by contribution drags on for too long
> 
> i'm more annoyed at seeing the maintainer merge another (newer) PR for this package but not even comment on this one

I understand your frustration, but at the same time I also very much can emphasize that sometimes it's hard to find the time to respond to all open-source related notifications. It is volunteer work after all.

> i was just a bit hesitant because 603 other commits sounds like a lot of opportunity for that patch to have unintended consequences, but it seems simple enough

That is also a valid point, but I would guess that the "breakage potential" of such a small patch is still smaller than that of an update to a nightly version.

> (bikeshedding side note: i like having some freedom in package formatting,
> like having a few short inputs on the same line,
> or having a closing `;` on a separate line in a package that gets refactored often
> or having parenthesis around a single logical statement in an `if` if there's a chance i'd want to change the content
> and think at least `nixpkgs-fmt` would be too strict in that regard)

I think the consistent formatting and "taking formatting off the table" during reviews would be worth it. Using formatters on parts of the tree without consensus has potential downsides (may happen multiple times with different formatters, makes git history a bit harder to use, increases diff size), but either way the changes here should be good to go if you add the reference to the upstream wayland issue.
