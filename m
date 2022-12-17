From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.1.0 -> 7.2.0
Date: Sat, 17 Dec 2022 18:59:30 +0000
Message-ID: <206163.c1356388270@nixpkgs.nixlore.dev>
In-Reply-To: <206163@nixpkgs.nixlore.dev>
References: <206163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206163#issuecomment-1356388270
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this kernel commit is supposed to fix the problem: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=1739c7017fb1d759965dcbab925ff5980a5318cb
> 
> So (after verifying that) we probably want to get Hydra running on a kernel including that patch ASAP. What's the fastest way to do that?

We open a PR with this patch, we push to a Hydra-enabled branch (a jobset), could be `python-test-refactoring` the commit SHA, then we force evaluate the jobset, then Hydra will chug this.

cc @roberth who might know proper ways to do this.
