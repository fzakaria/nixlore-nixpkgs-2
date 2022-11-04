From: "avanov" <avanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Fri, 04 Nov 2022 00:36:30 +0000
Message-ID: <199243.c1302824358@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#issuecomment-1302824358
X-GitHub-Login: avanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, it is.

lol, no

> And if there isn't someone else it's going to become my problem.

it already is "your problem" that packages are broken on ARM, which you may not recognise as your problem by the virtue of not having to deal with it as an end user, which is fair enough. But the problem exists, and there's a working branch with fixes for nixpkgs specifically. Why would you predicate fixing nixpkgs derivations on ARM on the ability and desire of upstream owners to accept patches for all broken packages in a timely manner?

> Again, already been waiting for two years.

have you considered it could be because of your unwillingness to unblock potential maintainers from delivering fixes to end users so that they opt not to engage into longer term commitments for a voluntary work of this kind? It could be that adding `pkgs.<name>.overrideAttrs` on their side is easier than dealing with a situation like this one. Nobody is benefitting from it, neither nixpkgs end users, not upstream owners.

> So this PR won't actually incentivize people to submit upstream fixes?

It doesn't follow from the point I made about parallelisation. What is clear though, is that the fixes under this PR do fix packages for downstream users without blocking others to submit patches upstream.

> This is a very different.

In what ways precisely?
