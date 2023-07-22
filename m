From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] writers: add data-centric writers
Date: Sat, 22 Jul 2023 15:39:38 +0000
Message-ID: <244835.c1646609359@nixpkgs.nixlore.dev>
In-Reply-To: <244835@nixpkgs.nixlore.dev>
References: <244835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244835#issuecomment-1646609359
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something to do with the test framework expecting derivations instead of recursive attributes. I'll take a look later.

Btw, the pypy and fsharp tests are still broken (that was already true before I started working on this).

For pypy, it looks like pypy2.withPackages is broken.

For fsharp I don't know. I fixed the noDeps test case but there is another issue with nuget.
