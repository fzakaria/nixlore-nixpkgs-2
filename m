From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers.writePython2: remove / writers.writePyPy{2,3}: init
Date: Wed, 15 Dec 2021 09:33:03 +0000
Message-ID: <150132.c994572834@nixpkgs.nixlore.dev>
In-Reply-To: <150132@nixpkgs.nixlore.dev>
References: <150132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150132#issuecomment-994572834
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, seems like the pypy3 writer test doesn't work for me

That is due to `pypy3Packages.bootstrapped-pip` not building. Nothing caused by this PR.
