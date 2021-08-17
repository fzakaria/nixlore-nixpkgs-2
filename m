From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.graphql-engine: 2.0.5 -> 2.0.7
Date: Tue, 17 Aug 2021 13:43:56 +0000
Message-ID: <134404.c900310987@nixpkgs.nixlore.dev>
In-Reply-To: <134404@nixpkgs.nixlore.dev>
References: <134404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134404#issuecomment-900310987
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, not sure I did it right. felt like I had to compile half of hackage :)
Ideally I want to use overrideScope and callPackage in the same file. so I don't export all the forked dependencies.
Also I guess there is no use in exporting pg-client?
