From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starlark: Patch tests to unbreak on aarch64
Date: Fri, 08 Jul 2022 14:49:35 +0000
Message-ID: <180605.c1179074834@nixpkgs.nixlore.dev>
In-Reply-To: <180605@nixpkgs.nixlore.dev>
References: <180605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180605#issuecomment-1179074834
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't get why you targeted this at `staging-next`. It's not a big rebuild and it was needed on `master` (and even 22.05 at a quick glance).

Yeah I wasn't sure myself either. I picked it up looking at the list of failing packages in Hydra's staging-next build. As you said, there was no good reason for this to go there instead of directly to master.

Thanks for changing the merge base, and tagging for 22.05 backport.
