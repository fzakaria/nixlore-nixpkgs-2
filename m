From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: Encourage maintainers to test cross-building
Date: Mon, 31 Aug 2020 14:43:54 +0000
Message-ID: <96568.c683823943@nixpkgs.nixlore.dev>
In-Reply-To: <96568@nixpkgs.nixlore.dev>
References: <96568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96568#issuecomment-683823943
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am always for being more strict / precise when defining dependencies, but I would estimate that this roughly breaks a shitload of builds with not always obvious solutions, so I doubt a lot of maintainers are willing to go the extra mile if they don't have to.

Setting it in the `stdenv`, probably, but setting it for packages that currently cross-compile, clearly no. Obviously that is an effort.

> Maybe it would be good if maintainers regularly checked for that when reviewing merge requests?

This is just shifting work to others.

I am closing this PR.
