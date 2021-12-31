From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_17-bin: add support for aarch64-darwin
Date: Fri, 31 Dec 2021 04:54:32 +0000
Message-ID: <152840.c1003268842@nixpkgs.nixlore.dev>
In-Reply-To: <152840@nixpkgs.nixlore.dev>
References: <152840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152840#issuecomment-1003268842
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I'd be happy to add myself as a maintainer if you'd like!

> You will need to disable *individual* failing tests by patching them out for macOS – as we have done in the past for Linux [1]. Make sure to reference the upstream issue in the patch(es) so that other maintainers can more easily determine when the patches can safely be removed. Disabling the entire test suite is needlessly risky given the number of Julia-related failures we have seen on macOS in particular.

This is not impossible, though it is quite onerous as the number of failing tests is non-trivial. I'll take a stab and see what I can come up with.

> Once you have tests enabled again, do make sure to set `sandbox = true` as it catches plenty of issues.

Ok, will do!

> Lastly, would it be possible to add macOS support for julia_16-bin to the PR as well? It feels odd if we would support macOS for Stable, but not the LTS.

I'd be happy to take a stab at aarch64-darwin support for julia_16-bin as well. In the spirit of keeping PRs small, would you mind if we did that in a separate PR though?
