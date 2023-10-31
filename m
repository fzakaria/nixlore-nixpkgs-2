From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Tue, 31 Oct 2023 17:47:15 +0000
Message-ID: <258614.c1787696550@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1787696550
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @RossComputerGuy Can you please split the initial `llvmPackages_16` copy out from [`llvmPackages_17: init`](https://github.com/NixOS/nixpkgs/pull/258614/commits/68467dfe89c85c6598d4b9a02dc3ace8c56b4c93) into its own commit? (for example: see the first commit on the initial LLVM [14](https://github.com/NixOS/nixpkgs/pull/162104/commits) and [15](https://github.com/NixOS/nixpkgs/pull/194634/commits) PRs)
> 
> @rrbutani To clarify my above post, I think I'm puzzled by this request: it appears as things stand that `llvmPackages_17: init` is a commit which copies the `git` directory almost verbatim. So I'm unclear if there is a change that @RossComputerGuy needs to fulfil here. It's just that the commit message doesn't say "Copy from llvmPackages_git"?
> 
> I'm worried that this PR is currently stalled, possibly without reason (or unclear reasons), anda s time goes on this becomes harder to merge since divergances will creep in with llvmPackages git and elsewhere. In the meantime, if it were merged, others could be testing and improving it as well, so there is an opportunity cost to not merging.

Usually, in my experience, the pattern is that we merge a LLVM update and everyone disappear and the maintenance churn is thrown to LLVM maintainers. :)

Stabilizing such an upgrade is crucial because we usually don't have people who do the maintenance / improvement over time after this because everyone is usually busy to something else and satisfied with the current state of things.
