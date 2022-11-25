From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell: 1.7.0 -> 1.7.1
Date: Fri, 25 Nov 2022 18:30:45 +0000
Message-ID: <188972.c1327774589@nixpkgs.nixlore.dev>
In-Reply-To: <188972@nixpkgs.nixlore.dev>
References: <188972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188972#issuecomment-1327774589
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot to change the hash:

```shellsession
[chuang@hawthorn:/etc/nixos]$ nix build nixpkgs#hunspell.src --rebuild
error: hash mismatch in fixed-output derivation '/nix/store/i9lcg6pqzqbmjpm14jhdmdpy4mfh267z-source.drv':
         specified: sha256-YSJztik0QTZFNR8k8Xu1hakyE16NziDavYVkEUCbtGM=
            got:    sha256-J1kgNUElRO63mtU62qU7asf7hht9oyplMIO9I/E6BPU=
```
