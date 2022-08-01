From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: simplify rebasing instructions
Date: Mon, 01 Aug 2022 19:38:17 +0000
Message-ID: <175352.c1201631471@nixpkgs.nixlore.dev>
In-Reply-To: <175352@nixpkgs.nixlore.dev>
References: <175352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175352#issuecomment-1201631471
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The triple dot syntax is documented in [`git-rebase(1)`](https://git-scm.com/docs/git-rebase#Documentation/git-rebase.txt---ontoltnewbasegt) and it looks like it behaves differently from the [`merge-base` command](https://git-scm.com/docs/git-merge-base#_description) when there are multiple merge bases. Not sure how often that happens in Nixpkgs.

I am not very familiar with merges in git so I will defer to others.
