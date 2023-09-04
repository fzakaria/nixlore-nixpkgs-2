From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 04 Sep 2023 00:44:10 +0000
Message-ID: <119132.c1704458297@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1704458297
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just have one nit (the one with optional string).
Could you squash the commits in like 2-3 commits max and rebase on master ?
(ofborg eval is failing and there are rebase conflicts).

regarding the change to build-mix, the honest answer is I have no idea. This looks good on principle so I would say, let's go ahead and merge it, and we will probably understand things better in the future.
I would perhaps add to the comment as to why this was added.
Something like `this was added because mobilizon needs to be able to read the config file of some of its dependencies` So that we don't loose track of why this was added.
