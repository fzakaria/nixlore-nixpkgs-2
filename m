From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopencm3: init at unstable-2023-08-16
Date: Sat, 26 Aug 2023 10:54:15 +0000
Message-ID: <251421.c1694256894@nixpkgs.nixlore.dev>
In-Reply-To: <251421@nixpkgs.nixlore.dev>
References: <251421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251421#issuecomment-1694256894
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is intended for cross compiling to arm-none only, which isn't supported by nixpkgs-review. You can checkout this PR in your nixpkgs repo and build it

```shell
cd nixpkgs
git fetch https://github.com/NixOS/nixpkgs pull/251421/head:pr251421
git checkout pr251421
nix-build . -A pkgsCross.arm-embedded.libopencm3
```
