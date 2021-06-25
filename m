From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: haskell/generic-builder: add benchmarkPhase
Date: Fri, 25 Jun 2021 01:14:37 +0000
Message-ID: <128012.c868114534@nixpkgs.nixlore.dev>
In-Reply-To: <128012@nixpkgs.nixlore.dev>
References: <128012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128012#issuecomment-868114534
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this looks good.

I think this is really just fixing a bug, since the documentation for `doBenchmark` says:

> doBenchmark enables dependency checking, compilation and **execution** for benchmarks listed in the package description file.

I would say that we shouldn't block this PR on adding a message to the changelog (but of course it would be better to do so!).
