From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Fri, 24 Feb 2023 23:22:01 +0000
Message-ID: <218035.c1444682137@nixpkgs.nixlore.dev>
In-Reply-To: <218035@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#issuecomment-1444682137
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Failed derivations

- [x] python3.10-torchinfo-1.64.drv (derivation hash: n4jdw6ybjxcrs5pl4qjv7i2hb5wmamq5)
  - https://gist.github.com/19cb88a6514449bcce3161a291e8955c
  - Failing test cases unrelated to this PR; doesn't even build on master due to `torchvision` failing
- [x] python3.10-treex-0.6.11.drv (derivation hash: aqr1jrf7wlqywagbg9bkhbdzfpbvbx9p)
  - https://gist.github.com/d71f6d2d34cb1ea18f25e0e1f8e602e8
  - Failing test cases unrelated to this PR
