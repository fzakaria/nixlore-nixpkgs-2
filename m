From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Request PRs describe themselves
Date: Mon, 07 Mar 2022 17:04:02 +0000
Message-ID: <162790.c1060914483@nixpkgs.nixlore.dev>
In-Reply-To: <162790@nixpkgs.nixlore.dev>
References: <162790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162790#issuecomment-1060914483
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Totally valid, but I'd like for this metadata to appear directly in the PR, scrolling through unrelated source code is annoying. If we can automate that meta.changelog gets evaluated (it often uses substitutions) and posted that'd be fine, too. I'm not aware meta.changelog gets used at all these days, expect maybe by r-ryantm.

That's fair, I personally think it's not a big deal to copy paste the link from `meta` since I'd already be looking at the diff when reviewing PRs, but I'm all for making that information more accesible.

As for the changelog though, I don't think it makes a lot of sense to require contributers to write one out if nothing has changed in the build process. If a package update just includes internal non-breaking changes I fail to see how a list of those is relevant to nixpkgs maintainers. Many projects don't have a changelog upstream, having to go through the projects history to write one yourself sounds like a burden to maintainers with no real benefit. I do think this would be nice if things have changed from a packaging perspective though, or a change is known to be potentially dangerous.

Also, how would this work if a single PR includes multiple new packages? Dependencies are often included in the same pull, should the author add links/descriptions for everything?

> That would be nice, too and it evens eliminates my point with variable substition. Maybe you could even edit the PR description to not generate comment notifications.

Sounds like a very interesting idea :eyes:
