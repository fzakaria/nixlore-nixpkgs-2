From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Request PRs describe themselves
Date: Mon, 07 Mar 2022 12:08:55 +0000
Message-ID: <162790.c1060619612@nixpkgs.nixlore.dev>
In-Reply-To: <162790@nixpkgs.nixlore.dev>
References: <162790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162790#issuecomment-1060619612
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't that what `meta` is for? A brief description and link to the homepage should already be present for all new packages.

Totally valid, but I'd like for this metadata to appear directly in the PR, scrolling through unrelated source code is annoying. If we can automate that `meta.changelog` gets evaluated (it often uses substitutions) and posted that'd be fine, too. I'm not aware `meta.changelog` gets used at all these days, expect maybe by r-ryantm.
