From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_1,linux_6_5: backport patch from 6.6 for NFS fix
Date: Fri, 22 Sep 2023 07:28:27 +0000
Message-ID: <256526.c1730937901@nixpkgs.nixlore.dev>
In-Reply-To: <256526@nixpkgs.nixlore.dev>
References: <256526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256526#issuecomment-1730937901
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it queued for a stable backport upstream?

I am not familiar with the upstream kernel backport process, but the upstream selinux maintainer [said](https://lore.kernel.org/selinux/f48a346737f99d7b82ecaf214ac2b77e.paul@paul-moore.com/):

> I'm also tagging this for the stable kernels even though this patch
> is only present in v6.6-rc1 because the original patch has a number
> of 'Fixes:' tags which means the stable folks will probably end up
> pulling it into their trees.

So it's supposed to eventually land on stable, I think?
