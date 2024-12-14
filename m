From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: outsource component tests
Date: Sat, 14 Dec 2024 06:20:51 +0000
Message-ID: <155060.c2542900092@nixpkgs.nixlore.dev>
In-Reply-To: <155060@nixpkgs.nixlore.dev>
References: <155060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155060#issuecomment-2542900092
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One big disadvantage of this approach is that it will artificially blow up the number of rebuilds caused by some PRs.
> 
> This has recently bitten us with `uv` updates which are now pointed to staging for no real good reason. I'm not a fan of this at all and think it needs to be reworked into something which doesn't have downstream knock-on effects.

@dotlambda @adisbladis 
I'm author of uv pull request.
I targeted staging because it was created when 24.11 release [restricting breaking release on every packages.](https://github.com/NixOS/nixpkgs/issues/339153)
