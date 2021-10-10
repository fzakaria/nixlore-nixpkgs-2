From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: 2.1.1 -> 2.1.2
Date: Sun, 10 Oct 2021 21:51:02 +0000
Message-ID: <96613.c939558463@nixpkgs.nixlore.dev>
In-Reply-To: <96613@nixpkgs.nixlore.dev>
References: <96613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96613#issuecomment-939558463
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, scs needs to be updated in lockstep with its python package. The cvxpy package also seems to be tightly coupled.

scs v3.0 is out but cvxpy support is still WIP: https://github.com/phschiele/cvxpy/pull/17. I will plan on doing a big bump to 3.x once the ecosystem is ready
