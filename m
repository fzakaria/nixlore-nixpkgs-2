From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] yfinance: fix build
Date: Thu, 25 Nov 2021 22:10:17 +0000
Message-ID: <147393.c979488931@nixpkgs.nixlore.dev>
In-Reply-To: <147393@nixpkgs.nixlore.dev>
References: <147393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147393#issuecomment-979488931
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am confused. `yfinance` appears to be building fine on 21.11 on all platforms: [hydra.nixos.org/eval/1725502?filter=yfinance&compare=1725195&full=](https://hydra.nixos.org/eval/1725502?filter=yfinance&compare=1725195&full=) [hydra.nixos.org/eval/1725427?filter=yfinance&compare=1725335&full=](https://hydra.nixos.org/eval/1725427?filter=yfinance&compare=1725335&full=)

locally it fails for me because it cant find lxml
