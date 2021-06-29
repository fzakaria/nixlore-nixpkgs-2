From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/periodic-merge: generalize from merge-staging
Date: Tue, 29 Jun 2021 16:39:28 +0000
Message-ID: <128300.c870751233@nixpkgs.nixlore.dev>
In-Reply-To: <128300@nixpkgs.nixlore.dev>
References: <128300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128300#issuecomment-870751233
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some sort of argument for doing the merges 4 times a day? It seems somewhat arbitrary to me, and I can't think of a reason why we wouldn't instead go with, for example, 6 times per day (more frequent), twice per day (slightly less frequent), or once per day (less frequent). Is 4 times a day a sweet spot?

Likely has something to do with staging-next being evalued every 12 hours. I don't have an idea how we would be able to cover multiple different cron jobs without creating multiple separate workflows.
