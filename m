From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.4.6-zen1 -> 6.4.7-zen1; linuxKernel.kernels.linux_zen: 6.4.6-lqx1 -> 6.4.7-lqx1
Date: Tue, 01 Aug 2023 12:15:07 +0000
Message-ID: <246433.c1660195051@nixpkgs.nixlore.dev>
In-Reply-To: <246433@nixpkgs.nixlore.dev>
References: <246433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246433#issuecomment-1660195051
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried three times with `nixpkgs-review pr 246433 -p linuxPackages_zen.kernel` to make sure I build nothing but the kernel and it failed all three times with that exact error. Trying a fourth time today worked fine for some reason, both zen and lqx build now.
> 
> Result of `nixpkgs-review pr 246433` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 84 packages marked as broken and skipped:
> 21 packages failed to build:
> 193 packages built:

Could be some issue in `master` that was fixed, because `nixpkgs-review` merges the current branch with `master`.
