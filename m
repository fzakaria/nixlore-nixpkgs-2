From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate modules docs to markdown
Date: Mon, 20 Jun 2022 17:07:47 +0000
Message-ID: <175586.c1160675502@nixpkgs.nixlore.dev>
In-Reply-To: <175586@nixpkgs.nixlore.dev>
References: <175586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175586#issuecomment-1160675502
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs

No problems here.

> nmd

Home Manager doesn't have to use `mdDoc` until they've updated their tooling, or they could make an instantaneous switch if they like. They control both their modules and their tooling, so I don't see a problem here.

> nixos-search

Flakes are experimental anyway, so I don't think this is a blocker?

----------

> a round through discourse

I don't think the PR needs more review. If anything pops up, we can fix it as we go. It'd be a nicer experience for contributors if their changes are actually mergeable. I'd say merge and then announce on discourse.
