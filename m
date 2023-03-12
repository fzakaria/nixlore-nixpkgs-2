From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.24-unstable-2022-11-24 -> 1.24-unstable-2023-03-02
Date: Sun, 12 Mar 2023 01:39:51 +0000
Message-ID: <220741.c1465067389@nixpkgs.nixlore.dev>
In-Reply-To: <220741@nixpkgs.nixlore.dev>
References: <220741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220741#issuecomment-1465067389
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since this is only used to build the kernel, we should merge it along with stable kernel updates to avoid excess rebuilds.
> 
> Should this go to staging then? I never understand how this all works, happy with the upgrade itself if whoever merges this is ok on the process.

Not if we can lump it in with the kernel updates.  Kernel updates are exempt from staging by policy, and since all this change would cause to be rebuilt are kernels, if we merge both at once, we can get this in with no extra rebuilds without forcing it through staging.

> Not much choice other than backporting this as well

Well, the alternative is trying to apply just the required pahole patch, rather than doing a whole update.  That's what we try to do for other things on stable, like security updates.
