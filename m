From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cvxpy: 1.1.11 -> 1.1.12
Date: Mon, 12 Apr 2021 14:38:11 +0000
Message-ID: <119225.c817867489@nixpkgs.nixlore.dev>
In-Reply-To: <119225@nixpkgs.nixlore.dev>
References: <119225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119225#issuecomment-817867489
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> I think on balance given the response from upstream ([cvxgrp/cvxpy#1241 (comment)](https://github.com/cvxgrp/cvxpy/issues/1241#issuecomment-780912155)) we should disable the ECOS_BB test that's failing on aarch64 in cvxpy.

Done in the last force-push.

> It looks like they recently added some OpenMP based parallelization. We may want to update the expression to compile that in? https://github.com/cvxgrp/cvxpy/releases/tag/v1.1.11

I have no objection to doing this, but it'll take some more time. How about I prototype that in my NUR repo, and upstream it to ``nixpkgs`` once I get the OpenMP parallelization working in a separate PR?
