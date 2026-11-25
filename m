From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opentracker: add overridable build flags
Date: Wed, 25 Nov 2026 21:11:37 +0000
Message-ID: <156795.c7174737406@nixpkgs.nixlore.dev>
In-Reply-To: <156795@nixpkgs.nixlore.dev>
References: <156795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156795#issuecomment-7174737406
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


- When rebasing onto master's opentracker 1.0, rework `ipv6`: the old `WANT_V6` switch no longer selects IPv6 support.
- Preserve 1.0's default full-scrape support: assigning `FEATURES` on the make command line replaces its defaults, so `fullscrape = false` would disable it.
