From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: 2021-10-01 -> 2021-10-05
Date: Thu, 07 Oct 2021 02:11:23 +0000
Message-ID: <140795.c937386621@nixpkgs.nixlore.dev>
In-Reply-To: <140795@nixpkgs.nixlore.dev>
References: <140795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140795#issuecomment-937386621
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think on this modification as a patch (like a `diff+patch`). Is this patch useful to all the other package managers?

Certainly, other distros will benefit from this modification, because they will not need to rediscover the wheel - read the makefile and discover that it passes the wrong parameters because it does not do a good job detecting the compiler.

This is not something restricted to us Nixpkgs, but rather it does interest the other packagers. 

Well, afaict Nixpkgs is the only package set containing CBQN, according to [Repology](https://repology.org/projects/?search=bqn), but it doesn't affect the point. Indeed it only confirms it: the only distro that packaged CBQN used an obscure language construction just to make the CBQN sources happy...

For the time being, using the `CC=$CC` trick will suffice.
Now I hope [the patch I submitted](https://github.com/dzaima/CBQN/pull/10) goes to approval.
