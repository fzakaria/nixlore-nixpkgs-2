From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-xdist: Treat --forked problems on darwin
Date: Tue, 04 Oct 2022 02:43:59 +0000
Message-ID: <194308.c1266322634@nixpkgs.nixlore.dev>
In-Reply-To: <194308@nixpkgs.nixlore.dev>
References: <194308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194308#issuecomment-1266322634
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After working around the `build` issue, I can verify that `poetry` is fixed for me.

I don't have a strong opinion on whether to disable fork safety or not. As a practical matter, I have never encountered this issue, though I read on the web that some people do. I'd be fine with that option too (e.g. for poetry).

In a vacuum, I would prefer to leave the option of forking to packages, but if forking solves a lot of problems that package managers / maintainers don't address, it makes sense to add it by default.
