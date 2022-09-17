From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Sat, 17 Sep 2022 13:53:07 +0000
Message-ID: <187639.c1250075783@nixpkgs.nixlore.dev>
In-Reply-To: <187639@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639#issuecomment-1250075783
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I only need to rebase on `python-test-refactoring` branch
> 
> +1

Done, but now, I do have… conflicts :C ?

> 
> > I did not understand exactly what was needed for Hydra to pick up this.
> 
> Push to `python-test-refactoring`, but let's do it after we have a baseline eval.

Alright!

> 
> > Should I also change the target of this PR?
> 
> This isn't needed. We're going to merge it into master when ok. We only use the branch for ad hoc evals on hydra. We don't have a merge train like staging, because these aren't mass-rebuilds.

Alright.
