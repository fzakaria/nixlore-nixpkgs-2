From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Sat, 25 Feb 2023 05:44:18 +0000
Message-ID: <218035.c1445002469@nixpkgs.nixlore.dev>
In-Reply-To: <218035@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#issuecomment-1445002469
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Failed derivations

- [x] python3.10-torchinfo-1.64.drv (derivation hash: n4jdw6ybjxcrs5pl4qjv7i2hb5wmamq5)
  - https://gist.github.com/19cb88a6514449bcce3161a291e8955c
  - Failing test cases unrelated to this PR; doesn't even build on master due to `torchvision` failing
- [x] python3.10-treex-0.6.11.drv (derivation hash: zp8514kqpmwsffk8nbagi2i6l1rkw8hc)
  - https://gist.github.com/a3651d44bc5aef31be315e4d67b517ea
  - Failing test cases unrelated to this PR
