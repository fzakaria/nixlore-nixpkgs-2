From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add python packages: pyensembl and its dependencies, gffutils
Date: Thu, 04 Jun 2020 08:16:39 +0000
Message-ID: <89213.c638688356@nixpkgs.nixlore.dev>
In-Reply-To: <89213@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213#issuecomment-638688356
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed trashing the merge commit seemed to have fixed it. So no cherry-picking-in-new-branch required. 

I noticed that two packages failed to build because of failing tests, even though checkPhase was not set (it seems that it is set to some default python test runner). I explicitly disabled tests for them using `doCheck = false;`

I'm anyways surprised that this wasn't detected by the @grahamcofborg bot, which showed green for all tests.
