From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] [20.09] Staging next
Date: Thu, 28 Jan 2021 18:24:01 +0000
Message-ID: <111020.c769283321@nixpkgs.nixlore.dev>
In-Reply-To: <111020@nixpkgs.nixlore.dev>
References: <111020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111020#issuecomment-769283321
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed a stale `linux_5_9` attribute:

```sh
% nix-build -A pkgs.linux_5_9
error: getting status of '/home/julian/src/own/nixpkgs/pkgs/os-specific/linux/kernel/linux-5.9.nix': No such file or directory
```

This might cause `grahamcofborg-eval` to fail, because it says:

```
getting status of '/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-0/pkgs/os-specific/linux/kernel/linux-5.9.nix': No such file or directory
```
