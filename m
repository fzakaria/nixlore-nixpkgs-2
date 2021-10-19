From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-documentation: discuss hydra builds
Date: Tue, 19 Oct 2021 03:43:58 +0000
Message-ID: <141229.c946342157@nixpkgs.nixlore.dev>
In-Reply-To: <141229@nixpkgs.nixlore.dev>
References: <141229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141229#issuecomment-946342157
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of using a chat room over a permanent github issue. I also just remembered that NixOS has a discourse site, as another place people might go for help. If we have clear guidelines then other users can refer newbies from discourse to matrix.

I propose:

1. Referring users to the matrix channel for R support, including requesting fixes to packages marked `broken`.
2. Establish a github issue label for people who don't know about the matrix channel, and for genuine issues that need fixing.

The channel would be the preferred way for getting help, but we leave the option of opening issues, especially for genuine bugs. PR's should ping @jbedo as a code owner though anyway, so it is mostly issues that need the tag. Putting `rPackages` in the title isn't reliable, because of typos and a history of also using `r-modules` in Nixpkgs.

> Core packages wouldn't be useful until we're generating automatic update PRs, they would form one necessary checks.

At this stage, identifying a set of core packages might be difficult or arbitrary anyway. Until we have automatic merging, should we just require that all packages are either building or marked as broken?
