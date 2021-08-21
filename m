From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmp: fix cross compilation to windows
Date: Sat, 21 Aug 2021 03:11:54 +0000
Message-ID: <132188.c903045561@nixpkgs.nixlore.dev>
In-Reply-To: <132188@nixpkgs.nixlore.dev>
References: <132188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132188#issuecomment-903045561
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems actually fixing this requires #38632, which in turn requires #132340, so I'm marking this as a draft for the time being.

`pkgsCross.mingwW64.gmp` builds again on `staging` (likely since https://github.com/NixOS/nixpkgs/pull/133479). 
I don't think this PR per-se is useful anymore, as the next improvement will come from the above linked PRs.
