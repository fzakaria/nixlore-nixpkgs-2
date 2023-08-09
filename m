From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.crytic-compile: 0.3.3 -> 0.3.4
Date: Wed, 09 Aug 2023 07:21:56 +0000
Message-ID: <247944.c1670805894@nixpkgs.nixlore.dev>
In-Reply-To: <247944@nixpkgs.nixlore.dev>
References: <247944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247944#issuecomment-1670805894
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a hash mismatch in one of the dependency's

I have just rebased this PR, and did it again:

Result of `nixpkgs-review pr 247944` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- echidna
- python310Packages.crytic-compile
- python310Packages.crytic-compile.dist
- slither-analyzer (python310Packages.slither-analyzer)
- slither-analyzer.dist (python310Packages.slither-analyzer.dist)
- python311Packages.crytic-compile
- python311Packages.crytic-compile.dist
- python311Packages.slither-analyzer
- python311Packages.slither-analyzer.dist

Everything works, so please provide more details on your end. Meanwhile let me ask:

@NixOS/ofborg  build echidna python310Packages.crytic-compile python311Packages.crytic-compile python311Packages.slither-analyzer
