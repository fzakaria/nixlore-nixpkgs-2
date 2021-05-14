From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: lib/flake
Date: Fri, 14 May 2021 05:31:36 +0000
Message-ID: <119967.c841017026@nixpkgs.nixlore.dev>
In-Reply-To: <119967@nixpkgs.nixlore.dev>
References: <119967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119967#issuecomment-841017026
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still interested in closing this PR via a merge.

For reasons fully exposed in https://github.com/divnix/digga/pull/7 and **strictly from the perspective of downstream consumers** it is sensible to split `lib` from nixpkgs at some point. \*

Yet, for @xaverdh 's argument about caching, this PR is also of immediate incremental technical benefit.

In short, this PR does no harm and therefore is pareto-dominated. \*\*

---

\* I don't intent triggering any monorepo splitting discussion here, please refer to that PR for input on that particular issue.

\*\* After the merge, some agents are better off, but no agent is worse off.
