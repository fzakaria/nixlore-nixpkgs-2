From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add auto label merge conflicts
Date: Wed, 30 Sep 2020 03:27:38 +0000
Message-ID: <99064.c701135110@nixpkgs.nixlore.dev>
In-Reply-To: <99064@nixpkgs.nixlore.dev>
References: <99064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99064#issuecomment-701135110
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this checks the 100 most recent PRs so we might want to run this a couple of times a day.

@zowoq I'm pretty sure it tries to fetch all the PRs, not just the most recent ones:
https://github.com/mschilde/auto-label-merge-conflicts/blob/2f64072651aa21e322975df6125041d5421a5864/lib/queries.ts#L78
