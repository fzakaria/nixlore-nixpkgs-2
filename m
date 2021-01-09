From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: use upstreamed patch
Date: Sat, 09 Jan 2021 18:50:50 +0000
Message-ID: <108730.c757350602@nixpkgs.nixlore.dev>
In-Reply-To: <108730@nixpkgs.nixlore.dev>
References: <108730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108730#issuecomment-757350602
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is the preferred way because we do not need to maintain the patch here.

@SuperSandro2000 please explain... We don't need to maintain our downstream patch, we can/must drop if after the next release anyway.

> That is not an issue. The patch is cached when it is merged

No. It might be cached once it is first build on Hydra but not immediately when merging. And I'm not sure if tarballs.nixos.org even caches patches as well (would make sense but I didn't check it).

> and if it is merged we can always update the commit and the hash which is way easier than maintaining the patch in tree.

We're not maintaining the patch here, it is already upstreamed (that is the important thing, not where we source the patch from).

> Yes, it is.

Agreed. Maybe your first statements came of wrong then but in any case: This PR is basically a no-op. But since the MR is merged now and we already have this PR (I usually try not to reject PRs :o) we can just merge it and be done with it.

@GrahamcOfBorg build libplacebo

@baloo Anyway, sorry that this discussion went a bit in other directions, and thanks again for the quick fix and upstreaming the patch! :)

(Edit: With the force-push I switched to the commit that is now in the master branch.)
