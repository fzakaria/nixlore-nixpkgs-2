From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Julia: reinit at latest
Date: Tue, 15 Sep 2020 16:41:10 +0000
Message-ID: <98043.c692835625@nixpkgs.nixlore.dev>
In-Reply-To: <98043@nixpkgs.nixlore.dev>
References: <98043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98043#issuecomment-692835625
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case, I think that julia 1.0 ought to be included, and I would also suggest that it be called `julia_10` or `julia_10_lts` rather than `julia_lts`, as people may wish to continue using it even after a new LTS release has been declared, and ideally one package will not upgrade to another without a human explicitly changing a derivation.  Says the blog post on [Julia's Release Process](https://julialang.org/blog/2019/08/release-process/#long_term_support):

> Fortunately, even [a new LTS branch] does not force people using Julia 1.0.x to upgrade: they can keep using the last 1.0.x version and packages that are compatible with it. At that point it will be the most stable, thoroughly tested, patched version of Julia in existence, so it will be safe to keep using indefinitely if one doesn't need newer features.
