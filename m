From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Fri, 09 Sep 2022 16:58:29 +0000
Message-ID: <187639.c1242226143@nixpkgs.nixlore.dev>
In-Reply-To: <187639@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639#issuecomment-1242226143
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only need to rebase on `python-test-refactoring` branch

:+1: 

> I did not understand exactly what was needed for Hydra to pick up this.

Push to `python-test-refactoring`, but let's do it after we have a baseline eval.

> Should I also change the target of this PR?

This isn't needed. We're going to merge it into master when ok. We only use the branch for ad hoc evals on hydra. We don't have a merge train like staging, because these aren't mass-rebuilds.
