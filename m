From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fetcher testing
Date: Sun, 19 Sep 2021 19:01:20 +0000
Message-ID: <136022.c922520523@nixpkgs.nixlore.dev>
In-Reply-To: <136022@nixpkgs.nixlore.dev>
References: <136022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136022#issuecomment-922520523
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

will having all the expressions in `packageTests.X` slow something(eval?) down
would it be possible to only have the ones that have tests be there

~is `packageTests` even needed since 
`nix build ".#fetchgit.tests.simple"` works?~

nix-build doesn't work like that`nix-build -A fetchgit.tests.simple`
