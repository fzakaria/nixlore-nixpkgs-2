From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak postgrest dependencies
Date: Mon, 11 Jul 2022 16:51:25 +0000
Message-ID: <181110.c1180641208@nixpkgs.nixlore.dev>
In-Reply-To: <181110@nixpkgs.nixlore.dev>
References: <181110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181110#issuecomment-1180641208
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> By the way, would it be better to file such PRs against `hasql-updates`?

`haskell-updates`, yes.

> Thanks! Unfortunately I had missed that the tests need to be skipped due to postgres in that first commit.

At least `hasql-implicits` compiles fine for me, maybe an issue specific to darwin?
