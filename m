From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.web3: fix darwin builds
Date: Fri, 25 Aug 2023 16:15:59 +0000
Message-ID: <251383.c1693608562@nixpkgs.nixlore.dev>
In-Reply-To: <251383@nixpkgs.nixlore.dev>
References: <251383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251383#issuecomment-1693608562
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 251383` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- echidna

  12 packages built:

- python310Packages.cairo-lang
- python310Packages.cairo-lang.dist
- slither-analyzer (python310Packages.slither-analyzer)
- slither-analyzer.dist (python310Packages.slither-analyzer.dist)
- python310Packages.web3
- python310Packages.web3.dist
- python311Packages.cairo-lang
- python311Packages.cairo-lang.dist
- python311Packages.slither-analyzer
- python311Packages.slither-analyzer.dist
- python311Packages.web3
- python311Packages.web3.dist

Note that the echidna package had been broken.
