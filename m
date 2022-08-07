From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: add patch for CVE-2022-35920
Date: Sun, 07 Aug 2022 18:08:43 +0000
Message-ID: <185577.c1207458503@nixpkgs.nixlore.dev>
In-Reply-To: <185577@nixpkgs.nixlore.dev>
References: <185577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185577#issuecomment-1207458503
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thoughts, merging this (with its internal patch) to `master` means it will become a permanent part of history and help bloat the repo, so maybe we should only apply this if we fail to bump sanic in a reasonable timeframe?

I'll open a PR for 22.05 though.
