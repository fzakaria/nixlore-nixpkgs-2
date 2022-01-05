From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,git}: disable new runtimes in useLLVM build
Date: Wed, 05 Jan 2022 16:28:14 +0000
Message-ID: <153463.c1005878146@nixpkgs.nixlore.dev>
In-Reply-To: <153463@nixpkgs.nixlore.dev>
References: <153463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153463#issuecomment-1005878146
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I _do_ hit this with my mobile-core work, which is based against nixpkgs-21.11; I'd rather not have to say "well, you ought to use master/unstable"... it will also break a lot of other things. I rely on the following target to work off of the same nixpkgs:
>
> […]
>
> ... sorry, I'm doing weird cross stuff, but I'd like to have more people do this, and as such using a stable branch like 21.11 as the base would be good.

Sure, as said, I'm happy to backport stuff if it is used. Backporting is just extra work or at least extra stuff to keep track off, so it doesn't make sense to do if there's no benefit to it. We don't have a policy of what *has* to be backported, just what *can* be. Since I personally prefer using unstable for these (and all) sorts of things, I'm generally not as invested in this as other, I suppose.
