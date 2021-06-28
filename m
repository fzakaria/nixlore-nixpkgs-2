From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/periodic-merge: generalize from merge-staging
Date: Mon, 28 Jun 2021 04:07:34 +0000
Message-ID: <128300.c869336759@nixpkgs.nixlore.dev>
In-Reply-To: <128300@nixpkgs.nixlore.dev>
References: <128300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128300#issuecomment-869336759
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was talking about this with @maralorn on Matrix, but maybe it makes sense to post it here as well.

Making this run every 6 hours means that it will run 4 times a day.  This means that people subscribed to these PRs could potentially get pinged an additional 4 times a day.  This seems a little excessive, since these updates are mostly non-actionable and not interesting.

Is there any way to work around this, or possibly drop the frequency to once per day?

-------------------------------------

This affects me personally in the `haskell-updates` PRs (like https://github.com/NixOS/nixpkgs/pull/127833).  Merging `master` into `haskell-updates` is mostly uninteresting (and I don't want to get notified about it), except in the case where `staging-next` has been merged into `master`.  I _really_ don't want to increase my GitHub notifications, but I also don't want to have to unsubscribe from these PRs that I should be watching.
