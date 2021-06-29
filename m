From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/periodic-merge: generalize from merge-staging
Date: Tue, 29 Jun 2021 04:11:37 +0000
Message-ID: <128300.c870216246@nixpkgs.nixlore.dev>
In-Reply-To: <128300@nixpkgs.nixlore.dev>
References: <128300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128300#issuecomment-870216246
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe unsubbing from "Pull Request Pushes" helps?

If this gets merged in as-is, that might be what I'll have to do.

Although, in general, I _do_ want to see pull request pushes.  However, the ones triggered from this PR would be both very(?) frequent and mostly uninteresting / non-actionable.

-----------------------------------

I sent another message about this on Matrix, but I guess I should post it here as well.

I want to be clear that I'm not opposed to this automatic merging workflow at all, just the amount of notifications that would be triggered by the frequency of the merging.

Is there some sort of argument for doing the merges 4 times a day? It seems somewhat arbitrary to me, and I can't think of a reason why we wouldn't instead go with, for example, 6 times per day (more frequent), twice per day (slightly less frequent), or once per day (less frequent).  Is 4 times a day a sweet spot?

In the case of `haskell-updates`, it seems like once-per-day (or once-every-other-day?) would be a good compromise.  I'm not sure about the other branches though.
