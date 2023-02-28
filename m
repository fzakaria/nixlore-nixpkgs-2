From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/haskell/hydra-report: Add comments with error causes to broken list
Date: Tue, 28 Feb 2023 23:02:00 +0000
Message-ID: <217242.r1318800670@nixpkgs.nixlore.dev>
In-Reply-To: <217242@nixpkgs.nixlore.dev>
References: <217242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217242#pullrequestreview-1318800670
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code looks good, and this seems reasonable.

The only concern I'd have is that the reason something is broken may change over time.  It is possible that having a link to broken build reports could be more confusing for users than helpful.  Although that is just speculation, and I think it is worthwhile to try out the change in this PR and see if we like it.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
