From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Fri, 08 Oct 2021 18:25:15 +0000
Message-ID: <140627.c939035096@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#issuecomment-939035096
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason this is one big PR instead of multiple smaller PRs? Do all of these packages rely on each other?

It is a chain of breakage. MyPy being updated breaks other python packages.
All packages here are related but possibly one (`errbot`) which showed up on `nixpkgs-review pr 140627` only once.
I'll remove `errbot`.

I did not mean this PR to get any big.

I'll break things down.
